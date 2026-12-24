From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glances: fix build
Date: Thu, 24 Dec 2026 15:22:37 +0000
Message-ID: <606844.c8037720856@nixpkgs.nixlore.dev>
In-Reply-To: <606844@nixpkgs.nixlore.dev>
References: <606844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606844#issuecomment-8037720856
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224152237.MFkA96zZRJpFphb7fs58h2NNMiQUHYpDfU_MuZwdGV0@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606844`
Commit: `ee4d6aea08b96ccbfd347d0eee04bd1ca87fa146`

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
FAILED tests/test_api.py::test_a_collection_view_is_keyed_by_primary_key - AssertionError: assert 3941 in {1: {&#x27;cmdline&#x27;: [&#x27;/nix/store/5vnddpqlkpiwd5p...
FAILED tests/test_api.py::test_processlist_is_not_narrowed_by_the_export_filter - AssertionError: assert 1 &gt; 1
FAILED tests/test_api.py::test_the_notebook_runs - IndexError: list index out of range
FAILED tests/test_fetch.py::test_bits_is_the_tui_network_unit - IndexError: list index out of range
FAILED tests/test_fetch.py::test_the_default_template_is_v4s_layout - AssertionError: 📡 NET
FAILED tests/test_fetch.py::test_a_v4_template_fails_with_a_hint - AssertionError: assert 0 == 2
FAILED tests/test_main.py::test_disable_config_exec_holds_under_issue_and_fetch[flag0-mode1] - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/hx7126sihp5cwj1fk5p4yklh49...
FAILED tests/test_main.py::test_disable_config_exec_holds_under_issue_and_fetch[flag1-mode1] - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/hx7126sihp5cwj1fk5p4yklh49...
FAILED tests/test_processes_cache.py::test_build_process_list_skips_only_the_process_raising_system_error - assert 3941 in set()
FAILED tests/test_routes.py::test_every_real_plugin_answers_through_rest - AssertionError: ip
= 11 failed, 4245 passed, 488 skipped, 7 deselected, 6 warnings in 2275.83s (0:37:55) =</pre>
