From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: remove marshmallow override
Date: Sat, 26 Dec 2026 09:28:04 +0000
Message-ID: <607168.c8089719253@nixpkgs.nixlore.dev>
In-Reply-To: <607168@nixpkgs.nixlore.dev>
References: <607168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607168#issuecomment-8089719253
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607168`
Commit: `30135b822c0dd195f2794a2badc6af3e793e8435`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- esphome-device-builder

  ✅ 4 packages built:

- esphome
- meshtasticd
- platformio (platformio-chrootenv)
- platformio-core

---
### `aarch64-darwin`

  ✅ 3 packages built:

- esphome
- esphome-device-builder
- platformio (platformio-core)

---

esphome-device-builder
<pre>
tests/test_ws_handler_branches.py::test_server_info_carries_desktop_update_capable
  /build/source/tests/test_ws_handler_branches.py:293: NotAppKeyWarning: It is recommended to use web.AppKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#application-s-config
    app[&quot;trusted_site&quot;] = True

tests/test_ws_handler_branches.py::test_server_info_ha_ingress_reflects_x_ingress_path_header
  /build/source/tests/test_ws_handler_branches.py:240: NotAppKeyWarning: It is recommended to use web.AppKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#application-s-config
    app[&quot;device_builder&quot;] = device_builder

tests/test_ws_handler_branches.py::test_server_info_ha_ingress_reflects_x_ingress_path_header
  /build/source/tests/test_ws_handler_branches.py:241: NotAppKeyWarning: It is recommended to use web.AppKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#application-s-config
    app[&quot;trusted_site&quot;] = True

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/helpers/test_standalone_import.py::test_helpers_import_standalone - Failed: Timeout (&gt;30.0s) from pytest-timeout.
==== 1 failed, 10061 passed, 25 skipped, 575 warnings in 220.39s (0:03:40) =====</pre>
