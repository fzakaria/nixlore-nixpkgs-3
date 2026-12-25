From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 5.0.0.1 -> 5.0.1
Date: Fri, 25 Dec 2026 06:26:19 +0000
Message-ID: <607005.c8058375076@nixpkgs.nixlore.dev>
In-Reply-To: <607005@nixpkgs.nixlore.dev>
References: <607005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607005#issuecomment-8058375076
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607005`
Commit: `bc0f05b87315a41c2c83b732d9e0dc724f72a963`

---
### `x86_64-linux`

  ✅ 1 package built:

- glances

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- glances

---
### `aarch64-darwin`

  ✅ 1 package built:

- glances

---

glances
<pre>    decoded = self.decode_complete(

tests/test_security.py::test_jwt_refuses_the_example_key_and_short_keys
  /nix/store/x1zvv414ysz4s0il5fykprabimycvaya-python3.14-pyjwt-2.15.1/lib/python3.14/site-packages/jwt/api_jwt.py:370: InsecureKeyLengthWarning: The HMAC key is 31 bytes long, which is below the minimum recommended length of 32 bytes for SHA256. See RFC 7518 Section 3.2.
    decoded = self.decode_complete(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_api.py::test_the_first_read_has_rates - assert False
FAILED tests/test_api.py::test_a_collection_view_is_keyed_by_primary_key - AssertionError: assert 3937 in {1: {&#x27;cmdline&#x27;: [&#x27;/nix/store/5vnddpqlkpiwd5p...
FAILED tests/test_api.py::test_processlist_is_not_narrowed_by_the_export_filter - AssertionError: assert 1 &gt; 1
FAILED tests/test_api.py::test_the_notebook_runs - IndexError: list index out of range
FAILED tests/test_fetch.py::test_bits_is_the_tui_network_unit - IndexError: list index out of range
FAILED tests/test_fetch.py::test_the_default_template_is_v4s_layout - AssertionError: 📡 NET
FAILED tests/test_fetch.py::test_a_v4_template_fails_with_a_hint - AssertionError: assert 0 == 2
FAILED tests/test_main.py::test_disable_config_exec_holds_under_issue_and_fetch[flag0-mode1] - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/hx7126sihp5cwj1fk5p4yklh49...
FAILED tests/test_main.py::test_disable_config_exec_holds_under_issue_and_fetch[flag1-mode1] - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/hx7126sihp5cwj1fk5p4yklh49...
FAILED tests/test_processes_cache.py::test_build_process_list_skips_only_the_process_raising_system_error - assert 3937 in set()
FAILED tests/test_routes.py::test_every_real_plugin_answers_through_rest - AssertionError: ip
= 11 failed, 4512 passed, 500 skipped, 7 deselected, 6 warnings in 2680.95s (0:44:40) =</pre>
