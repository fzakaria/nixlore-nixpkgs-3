From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest-bdd: 7.1.2 -> 9.0.1
Date: Tue, 15 Dec 2026 22:58:41 +0000
Message-ID: <602972.c7752658839@nixpkgs.nixlore.dev>
In-Reply-To: <602972@nixpkgs.nixlore.dev>
References: <602972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602972#issuecomment-7752658839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602972`
Commit: `689e9f3975ac7f316fa28931ba41c30e15df83dc`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- boofuzz

  ✅ 35 packages built:

- aider-chat-with-bedrock
- aider-chat
- aider-chat-with-playwright
- beancount-share
- aider-chat-with-browser
- jrnl
- adscan
- aider-chat-with-help
- aider-chat-full
- python313Packages.beancount-plugin-utils
- gnome-frog
- python313Packages.gherkin-official
- humanbound
- python313Packages.elastic-apm
- python313Packages.openshift
- lasuite-meet
- lasuite-docs
- python313Packages.pytest-bdd
- python314Packages.beancount-plugin-utils
- python314Packages.elastic-apm
- python314Packages.gherkin-official
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.openshift
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.pytest-bdd
- tftui
- python313Packages.ploomber-core
- python313Packages.jupysql-plugin
- python313Packages.jupysql
- python313Packages.posthog
- lasuite-drive
- vectorcode
- vimPlugins.vectorcode-nvim

---

boofuzz
<pre>    if not isinstance(default_value, ByteString):

unit_tests/test_bytes.py::TestBytes::test_mutations
unit_tests/test_bytes.py::TestBytes::test_mutations_max_len
unit_tests/test_bytes.py::TestBytes::test_mutations_size
unit_tests/test_primitives.py::TestPrimitives::test_bytes
unit_tests/test_primitives.py::TestPrimitives::test_bytes
unit_tests/test_primitives.py::TestPrimitives::test_bytes
unit_tests/test_primitives.py::TestPrimitives::test_bytes
  /build/source/boofuzz/primitives/bytes.py:135: DeprecationWarning: &#x27;collections.abc.ByteString&#x27; is deprecated and slated for removal in Python 3.17
    if not isinstance(padding, ByteString):

unit_tests/test_fuzz_logger_csv.py: 46 warnings
  /build/source/boofuzz/fuzz_logger_csv.py:24: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    s = datetime.datetime.utcnow().isoformat()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED unit_tests/test_helpers_udp_checksum.py::test_max_length__1_1 - pytest_bdd.exceptions.StepDefinitionNotFoundError: Step definition is not f...
===== 1 failed, 183 passed, 2 skipped, 18 deselected, 60 warnings in 1.30s =====</pre>
