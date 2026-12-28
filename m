From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.python-roborock: 7.26.1 -> 7.41.0
Date: Mon, 28 Dec 2026 04:02:49 +0000
Message-ID: <608326.c8138586523@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326#issuecomment-8138586523
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228040249.-PSy0fseNGhwWaJCDsxA3588LqQB2laraGUgT-twnmw@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608326`
Commit: `e03a092c8a816384075d89fea58a5a7dac716325`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.roborock

  ✅ 1 package built:

- python314Packages.python-roborock

---

tests.home-assistant-components.roborock
<pre>    request[KEY_HASS_USER] = refresh_token.user

tests/components/roborock/test_diagnostics.py::test_diagnostics
  /build/source/homeassistant/components/http/auth.py:148: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_REFRESH_TOKEN_ID] = refresh_token.id

tests/components/roborock/test_diagnostics.py::test_diagnostics
  /build/source/homeassistant/components/http/auth.py:250: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_AUTHENTICATED] = authenticated

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 140 snapshots passed. 121 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/roborock/test_sensor.py::test_sensors - AssertionError: assert [+ received] == [- snapshot]
=========== 1 failed, 312 passed, 2463 warnings in 97.73s (0:01:37) ============</pre>
