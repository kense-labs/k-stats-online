namespace stats_online_core;

import std;
import math;

inline fn welford_step(count: i64&, mean: f64&, m2: f64&, x: f64) {
    count += 1;
    let delta = x - mean;
    mean += delta / (count * 1.0);
    let delta2 = x - mean;
    m2 += delta * delta2;
}
