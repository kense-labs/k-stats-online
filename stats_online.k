namespace stats_online;

import std;
import math;
import .internal.stats_online_core;

struct OnlineState {
    ok:       bool = false,
    rc:       i64  = 0,
    count:    i64  = 0,
    missing:  i64  = 0,
    mean:     f64  = 0.0,
    variance: f64  = 0.0,
    defined:  bool = false,
}

inline fn online_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid ddof parameter"; }
    if rc == 2 { return "infinite observation"; }
    return "insufficient degrees of freedom";
}

inline fn update(xs: const f64[:], ddof: i64) -> OnlineState {
    if ddof < 0 || ddof > 2 {
        return OnlineState { ok: false, rc: 1, .. };
    }
    var cnt:  i64 = 0;
    var miss: i64 = 0;
    var mean = 0.0;
    var m2 = 0.0;
    for i in 0..xs.len {
        let x = xs[i];
        if is_nan(x) {
            miss += 1;
            continue;
        }
        if !is_finite(x) {
            return OnlineState { ok: false, rc: 2, .. };
        }
        stats_online_core::welford_step(cnt, mean, m2, x);
    }
    if cnt <= ddof {
        return OnlineState { ok: false, rc: 3, count: cnt, missing: miss, mean: mean, variance: 0.0, defined: false };
    }
    let var_v = m2 / ((cnt - ddof) * 1.0);
    return OnlineState { ok: true, rc: 0, count: cnt, missing: miss, mean: mean, variance: var_v, defined: true };
}
