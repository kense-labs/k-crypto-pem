import std;
import crypto_pem from "..";

fn main() {
    let s = "-----BEGIN TEST-----\r\nYWJj\r\n-----END TEST-----\n-----BEGIN KEY-----\nZA==\n-----END KEY-----";
    var b: u8[>..] = []; let pos = crypto_pem::read_blocks(s, 0, "TEST", b);
    assert(pos > 0 && crypto_pem::read_blocks(s, pos, "KEY", b) == s.len && b[..] == "abcd");
    assert(crypto_pem::read_blocks(s, 0, "KEY", b) == -1 && b[..] == "abcd");
    assert(crypto_pem::read_blocks("-----BEGIN TEST-----\nYWJj\n", 0, "TEST", b) == -1);
    print("E2E OK");
}
