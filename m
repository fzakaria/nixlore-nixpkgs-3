From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rift-wm: 0.8.5 -> 0.9.4
Date: Mon, 21 Dec 2026 10:50:47 +0000
Message-ID: <595960.c7909633855@nixpkgs.nixlore.dev>
In-Reply-To: <595960@nixpkgs.nixlore.dev>
References: <595960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595960#issuecomment-7909633855
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221105047.w0mK8q9TbrQV1CPJLXwWeNpYQ0yW6_GPr-66uTJzXqg@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595960`
Commit: `ecbe04d1411645c65919dab2e386ef4c1a814c44`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- rift-wm

---

rift-wm
<pre>
    thread &#x27;sys::accessibility::tests::resolves_target_all_apps_constants_on_macos_27_3&#x27; (1988713) panicked at src/sys/accessibility.rs:236:18:
    macOS 27.3+ should export target-all-applications AX constants
    note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

  Cancelling due to test failure: 9 tests still running
        PASS [   0.018s] rift-wm sys::executor::tests::executor_drops_main_task_on_unwind
        PASS [   0.021s] rift-wm sys::enhanced_ui::tests::deferred_restore_coalesces_back_to_back_bursts_and_restores_after_cooldown
        PASS [   0.021s] rift-wm sys::enhanced_ui::tests::transient_read_errors_retry_on_subsequent_frames
        PASS [   0.020s] rift-wm sys::gesture::tests::ownership_transitions_preserve_native_sequences
        PASS [   0.022s] rift-wm sys::executor::tests::executor_runs
        PASS [   0.018s] rift-wm sys::gesture::tests::undecided_native_begin_has_bounded_hold
        PASS [   0.030s] rift-wm sys::gesture::tests::cancellation_clears_native_velocity_and_scroll_momentum
        PASS [   0.033s] rift-wm sys::gesture::tests::claimed_trackpad_sequence_does_not_swallow_a_mouse_wheel_after_lift
        PASS [   0.052s] rift-wm sys::executor::tests::channel_works
------------
     Summary [   2.403s] 741/811 tests run: 740 passed, 1 failed, 1 skipped
        FAIL [   0.033s] rift-wm sys::accessibility::tests::resolves_target_all_apps_constants_on_macos_27_3
warning: 70/811 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
error: test run failed</pre>
