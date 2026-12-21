namespace sql_mysql;

import std;
import net;

struct Row { value: u8[..250] = "", is_null: bool = false }
inline fn decode(p: const u8[:], out: Row&) -> bool {
    if p.len < 1 { return false; } let n = p[0] as i64;
    if n == 251 && p.len == 1 { out = Row { "", true }; return true; }
    if n >= 251 || n > p.len - 1 || n < p.len - 1 { return false; }
    out = Row { p[1..], false }; return true;
}
inline fn query_rows(sock: i64, sql: const u8[:]) -> bool {
    if sql.len == 0 || sql.len > 16777214 { return false; }
    let n = sql.len + 1; let head: u8[5] = [n as! u8, (n >> 8) as! u8, (n >> 16) as! u8, 0, 3];
    var b = str(head); b.append(sql); return net::write(sock, b) == b.len;
}
fn read_row(sock: i64, sequence: u8, out: Row&) -> bool {
    var b: u8[>..] = []; while b.len < 4 { if net::read(sock, b, 4 - b.len) <= 0 { return false; } }
    if b[1] != 0 || b[2] != 0 || b[3] != sequence { return false; }
    let n = 4 + (b[0] as i64); while b.len < n { if net::read(sock, b, n - b.len) <= 0 { return false; } }
    return decode(b[4..], out);
}
