import std;
import sql_mysql from "..";
import net;

fn main() {
    let l = net::listen_tcp("127.0.0.1", 0); assert(l > 0); defer net::close(l);
    let c = net::connect_tcp("127.0.0.1", net::local_port(l), 1000); let peer = net::accept(l, 1000);
    assert(c > 0 && peer > 0); defer net::close(peer); defer net::close(c);
    assert(net::set_timeout(c, 1000, 1000) && net::set_timeout(peer, 1000, 1000));

    assert(sql_mysql::query_rows(c, "SELECT NULL")); var query: u8[>..] = []; assert(net::read(peer, query, 128) > 0 && query[4] == 3 && query[5..] == "SELECT NULL");
    let wire: u8[10] = [1, 0, 0, 4, 251, 1, 0, 0, 5, 0]; assert(net::write(peer, wire) == 10);
    var row = sql_mysql::Row { .. }; assert(sql_mysql::read_row(c, 4, row) && row.is_null && sql_mysql::read_row(c, 5, row) && !row.is_null && row.value.len == 0);
    print("E2E OK");
}
