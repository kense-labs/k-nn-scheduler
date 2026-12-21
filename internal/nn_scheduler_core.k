namespace nn_scheduler_core;

import std;
import math;

inline fn cosine_interp(min_lr: f64, max_lr: f64, progress: f64) -> f64 {
    let p = if progress < 0.0 { 0.0 } else if progress > 1.0 { 1.0 } else { progress };
    return min_lr + 0.5 * (max_lr - min_lr) * (1.0 + cos(3.14159265358979323846 * p));
}
