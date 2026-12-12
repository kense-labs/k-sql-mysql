import std;
import sql_mysql from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { var b: u8[16] = [97; 16]; b[0] = (i / 16) as u8; var r = sql_mysql::Row { "old", true }; let ok = sql_mysql::decode(b[..i % 16 + 1], r);
        law(i, i / 16 == i % 16, ok, if ok { !r.is_null && r.value.len == i % 16 } else { r.is_null && r.value[..] == "old" }); }
}
