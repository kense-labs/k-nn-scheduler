namespace nn_scheduler;

import std;
import math;
import .internal.nn_scheduler_core;

struct LrOut {
    ok:        bool = false,
    rc:        i64  = 0,
    lr:        f64  = 0.0,
    in_warmup: bool = false,
}

fn scheduler_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid step, warmup, total_steps, or lr bounds";
}

fn next_rate(step: i64, warmup: i64, total_steps: i64, min_lr: f64, max_lr: f64) -> LrOut {
    if step < 0 || total_steps < 1 || warmup < 0 || warmup > total_steps || min_lr < 0.0 || max_lr <= min_lr {
        return LrOut { ok: false, rc: 1, .. };
    }
    if warmup > 0 && step < warmup {
        let frac = ((step + 1) * 1.0) / (warmup * 1.0);
        let lr = min_lr + (max_lr - min_lr) * frac;
        return LrOut { ok: true, rc: 0, lr: lr, in_warmup: true };
    }
    if step >= total_steps {
        return LrOut { ok: true, rc: 0, lr: min_lr, in_warmup: false };
    }
    let decay_len = total_steps - warmup;
    if decay_len <= 0 {
        return LrOut { ok: true, rc: 0, lr: max_lr, in_warmup: false };
    }
    let progress = ((step - warmup) * 1.0) / (decay_len * 1.0);
    return LrOut { ok: true, rc: 0, lr: nn_scheduler_core::cosine_interp(min_lr, max_lr, progress), in_warmup: false };
}
