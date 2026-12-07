From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glab-tui: 0.9.1 -> 0.10.0
Date: Mon, 07 Dec 2026 20:48:22 +0000
Message-ID: <598174.c7495673226@nixpkgs.nixlore.dev>
In-Reply-To: <598174@nixpkgs.nixlore.dev>
References: <598174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598174#issuecomment-7495673226
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207204822.YKH2r0U7cLMD9w0URTSpfEuVzIaZ5lIIHkOACNhXrOM@z>

```
  glab-tui> failures:
  glab-tui>     backend::gh::tests::local_pr_diff_fetches_missing_commits_without_touching_the_clone
  glab-tui>     backend::logged_command::tests::rerun_of_a_failing_call_reports_its_stderr
  glab-tui>     backend::logged_command::tests::rerun_of_a_large_output_keeps_the_logged_prefix_and_marks_it_truncated
  glab-tui>     backend::logged_command::tests::rerun_replays_arguments_and_stdin_and_records_the_output
  glab-tui>     handlers::overlays::selector::tests::switching_repository_marks_cached_branches_and_environments_restored
  glab-tui>     handlers::overlays::selector::tests::switching_repository_onto_a_cached_branches_tab_shows_it_without_loading
  glab-tui>     utils::cache::tests::test_get_available_groups_derives_from_cache_repos
  glab-tui> 
  glab-tui> test result: FAILED. 1578 passed; 7 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.29s
```
