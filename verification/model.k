import std;
import nn_scheduler from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ws = [0, 2, 4, 5];
    for wi in 0..4 {
        let w = ws[wi];
        for step in -1..5 {
            let res = nn_scheduler::next_rate(step, w, 4, 0.1, 1.0);
            let expected = step >= 0 && w <= 4;
            let post = if expected {
                res.rc == 0 && res.lr >= 0.1 - 1.0e-12 && res.lr <= 1.0 + 1.0e-12
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
