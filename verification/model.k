import std;
import crypto_pem from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let tags = ["CERTIFICATE", "PUBLIC KEY", "TEST", "X"];
    for i in 32 { let a = tags[i % 4]; let b = tags[i / 4 % 4]; let s = str("-----BEGIN ", a, "-----\n", if i < 16 { "YQ==" } else { "YQ=!" }, "\n-----END ", b, "-----");
        var out = str("x"); let pos = crypto_pem::read_blocks(s, 0, a, out);
        law(i, i < 16 && i % 4 == i / 4, pos > 0, if pos > 0 { pos == s.len && out[..] == "xa" } else { out[..] == "x" }); }
}
