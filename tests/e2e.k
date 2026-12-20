import std;
import math;
import stats_online from "..";

fn main() {
    let xs = [2.0, 4.0, 4.0, 4.0, 5.0, 5.0, 7.0, 9.0];
    let r = stats_online::update(xs[..], 0);
    assert(r.ok && r.defined && r.count == 8 && abs(r.mean - 5.0) < 1.0e-12 && abs(r.variance - 4.0) < 1.0e-12);

    let one = [3.0];
    let bad = stats_online::update(one[..], 1);
    assert(!bad.ok && bad.rc == 3 && !bad.defined);
    assert(stats_online::online_diagnostic(bad.rc) == "insufficient degrees of freedom");

    let with_nan = [1.0, sqrt(-1.0), 3.0, 5.0];
    let r2 = stats_online::update(with_nan[..], 1);
    assert(r2.ok && r2.count == 3 && r2.missing == 1 && abs(r2.mean - 3.0) < 1.0e-12 && abs(r2.variance - 4.0) < 1.0e-12);
    print("E2E OK");
}
