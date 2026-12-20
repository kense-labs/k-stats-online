import std;
import math;
import stats_online from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ddof in -1..4 {
        for n in 0..4 {
            var xs: f64[>..] = [];
            for i in 0..n { xs.push((i * 2) * 1.0); }
            let res = stats_online::update(xs[..], ddof);
            let exp = ddof >= 0 && ddof <= 2 && n > ddof;
            let post = if exp {
                res.rc == 0 && res.defined && res.count == n && res.variance >= 0.0
            } else {
                res.rc > 0 && !res.defined
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
