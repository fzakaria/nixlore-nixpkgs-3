From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: run all tests including those requiring git-lfs
Date: Mon, 21 Dec 2026 10:19:20 +0000
Message-ID: <560711.c7908884286@nixpkgs.nixlore.dev>
In-Reply-To: <560711@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711#issuecomment-7908884286
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560711`
Commit: `100f51a5a4b008450bd7658f60b5af54ea357809`

---
### `aarch64-linux`

  ✅ 1 package built:

- mcap-cli

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- mcap-cli

---

mcap-cli
<pre>    source::tests::remote_http_range_status_error_is_concise
    source::tests::remote_http_status_error_prefers_http_error_over_mcap_parse_error
    source::tests::remote_http_trailing_magic_without_footer_reports_missing_footer
    source::tests::remote_http_truncated_mcap_suggests_recover
    source::tests::remote_mcap_summary_uses_range_get_when_head_is_rejected
    source::tests::remote_mcap_summary_uses_range_reader
    source::tests::remote_mcap_without_range_support_falls_back_with_scan_opt_in
    source::tests::remote_mcap_without_range_support_requires_scan_opt_in
    source::tests::remote_range_probe_errors_on_unknown_content_range_total
    source::tests::remote_range_probe_rejects_gzip_content_encoding
    source::tests::remote_range_read_absorbs_a_short_server_error_burst_inside_object_store
    source::tests::remote_range_read_gives_up_after_response_attempts
    source::tests::remote_range_read_retries_a_hung_response_head
    source::tests::remote_summary_read_requires_scan_for_oversized_summary_section
    source::tests::remote_summary_recovers_when_server_rejects_suffix_ranges
    source::tests::remote_summary_uses_single_http_request_when_tail_contains_summary

test result: FAILED. 386 passed; 52 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.15s

error: test failed, to rerun pass `--bin mcap`</pre>
