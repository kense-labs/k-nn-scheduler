import std;
import math;
import nn_scheduler from "..";

fn main() {
    let w0 = nn_scheduler::next_rate(0, 2, 10, 0.0, 1.0);
    let w1 = nn_scheduler::next_rate(1, 2, 10, 0.0, 1.0);
    let end = nn_scheduler::next_rate(10, 2, 10, 0.01, 1.0);
    assert(w0.ok && w0.in_warmup && abs(w0.lr - 0.5) < 1.0e-12 && abs(w1.lr - 1.0) < 1.0e-12 && end.ok && abs(end.lr - 0.01) < 1.0e-12);

    let bad = nn_scheduler::next_rate(-1, 2, 10, 0.0, 1.0);
    assert(!bad.ok && bad.rc == 1);
    assert(nn_scheduler::scheduler_diagnostic(bad.rc) == "invalid step, warmup, total_steps, or lr bounds");

    let mid = nn_scheduler::next_rate(6, 2, 10, 0.0, 1.0);
    assert(mid.ok && !mid.in_warmup && abs(mid.lr - 0.5) < 1.0e-12);
    assert(nn_scheduler::scheduler_diagnostic(0) == "ok");
    print("E2E OK");
}
