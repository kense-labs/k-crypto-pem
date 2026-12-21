namespace crypto_pem;

import std;
import base64;

inline fn pem_diagnostic(at: i64) -> u8[>..] { return str("invalid PEM at ", at); }
fn read_blocks(s: const u8[:], at: i64, label: const u8[:], out: u8[>..]&) -> i64 {
    if at < 0 || at >= s.len || label.len == 0 { return -1; }
    for c in label { if !(c == ' ' || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9')) { return -1; } }
    let head = str("-----BEGIN ", label, "-----"); let end = str("-----END ", label, "-----");
    var pos = at; var started = false; var data = str("");
    for row in split(s[at..], '\n') {
        pos = min(s.len, pos + row.len + 1);
        let t = trim(row);
        if !started { if t.len == 0 { continue; } if t != head[..] { return -1; } started = true; continue; }
        if starts_with(t, "-----") {
            if trim(row) != end[..] || data.len == 0 { return -1; }
            var bin:   u8[>..] = []; if !base64::decode(bin, data) { return -1; }
            var check: u8[>..] = []; base64::encode(check, bin); if check[..] != data[..] { return -1; }
            out.append(bin); return pos; }
        data.append(t); }
    return -1;
}
