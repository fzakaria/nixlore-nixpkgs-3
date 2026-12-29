From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: 2.5.1 -> 2.10.0
Date: Tue, 29 Dec 2026 01:26:48 +0000
Message-ID: <594731.c8170432886@nixpkgs.nixlore.dev>
In-Reply-To: <594731@nixpkgs.nixlore.dev>
References: <594731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594731#issuecomment-8170432886
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229012648.ukrFhkJ9rl5Lc4bDB3wEO2WGrdKzsn6u3CGgPys7xHw@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594731`
Commit: `4bfae2fdc82672bc5a97a44647f198ad7a411d67`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- watchexec
- devmode

---

watchexec
<pre>

failures:
    configured_root_is_reacquired_after_delete_and_recreate
    dangling_symlink_is_not_reported_as_a_scan_error
    directories_created_or_moved_in_after_readiness_are_covered
    explicit_file_root_can_be_replaced_by_a_directory
    explicit_file_root_survives_repeated_replacement
    explicit_nonrecursive_root_does_not_report_grandchildren
    explicit_symlink_root_receives_target_events
    follow_symlinks_controls_watching_external_directory_targets
    initially_missing_nonrecursive_root_reports_later_children
    path_local_scan_error_is_reported_without_stopping_worker
    recursive_filter_prunes_ignored_subtree
    removing_overlapping_parent_root_keeps_explicit_child_root_active
    replacing_filterer_live_prunes_and_discovers_existing_subtrees

test result: FAILED. 1 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out; finished in 10.06s

error: test failed, to rerun pass `-p watchexec --test fs_worker_real`</pre>
