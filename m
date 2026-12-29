From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: add macOS bundle
Date: Tue, 29 Dec 2026 02:51:30 +0000
Message-ID: <581977.c8172226562@nixpkgs.nixlore.dev>
In-Reply-To: <581977@nixpkgs.nixlore.dev>
References: <581977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581977#issuecomment-8172226562
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581977`
Commit: `bd63c0385a0d71a023feeb598df35c6624194ba5`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- photocraft

---

photocraft
<pre>test batch::batch_action_set_tests::batch_skips_save_and_view_steps_inside_an_action_set ... ok
test batch::batch_action_set_tests::batch_picks_up_tx_textures_and_writes_the_chosen_format ... ok
test batch::batch_action_set_tests::batch_plays_an_action_that_calls_another_action_of_its_set ... ok
test document::missing_font_warning_tests::missing_typeface_is_reported_by_run_info_and_convert ... ok

failures:

---- batch::tests::batch_inputs_recognize_gimp_xcf_names_but_not_arbitrary_gzip stdout ----

thread &#x27;batch::tests::batch_inputs_recognize_gimp_xcf_names_but_not_arbitrary_gzip&#x27; (764824) panicked at apps/photocraft-cli/src/batch.rs:383:40:
called `Result::unwrap()` on an `Err` value: Os { code: 92, kind: Uncategorized, message: &quot;Illegal byte sequence&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    batch::tests::batch_inputs_recognize_gimp_xcf_names_but_not_arbitrary_gzip

test result: FAILED. 13 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.17s

error: test failed, to rerun pass `-p photocraft-cli --lib`</pre>
