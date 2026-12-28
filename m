From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mobly: 1.13.1 -> 1.14
Date: Mon, 28 Dec 2026 23:21:02 +0000
Message-ID: <606770.c8167606258@nixpkgs.nixlore.dev>
In-Reply-To: <606770@nixpkgs.nixlore.dev>
References: <606770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606770#issuecomment-8167606258
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606770`
Commit: `6374ac82abfb194cf8189cd732801a449f94a510`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- home-assistant-custom-components.spook
- tests.home-assistant-components.switchbot_cloud

  ✅ 35 packages built:

- python-matter-server
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-wheels
- python314Packages.matter-python-client
- python314Packages.mobly
- python314Packages.python-matter-server
- python315Packages.mobly
- tests.home-assistant-components.abrp
- tests.home-assistant-components.alexa
- tests.home-assistant-components.august
- tests.home-assistant-components.automation
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.default_config
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.yale
- tests.home-assistant-components.yolink

---

home-assistant-custom-components.spook
<pre>tests/ectoplasms/http/services/test_unban_ip.py::test_a_request_from_the_address_is_let_in_again
tests/frontend/test_browser_tab.py::test_an_uploaded_icon_is_the_icon_of_the_app
  /nix/store/bfmkmi73g8nqxc9ryg8kwcdmblj4gcdh-homeassistant-2026.12.3/lib/python3.14/site-packages/homeassistant/components/http/auth.py:147: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_USER] = refresh_token.user

tests/ectoplasms/lovelace/repairs/test_hacsfiles_is_local_community.py::test_hacsfiles_and_local_community_serve_the_same_file
tests/ectoplasms/spook/test_settings_websocket.py::test_an_administrator_sets_a_browser_tab_title_and_icon
tests/ectoplasms/http/services/test_unban_ip.py::test_a_request_from_the_address_is_let_in_again
tests/frontend/test_browser_tab.py::test_an_uploaded_icon_is_the_icon_of_the_app
  /nix/store/bfmkmi73g8nqxc9ryg8kwcdmblj4gcdh-homeassistant-2026.12.3/lib/python3.14/site-packages/homeassistant/components/http/auth.py:148: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_REFRESH_TOKEN_ID] = refresh_token.id

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
342 snapshots passed.
=========================== short test summary info ============================
FAILED tests/xray/links/test_zwave_js.py::test_the_library_is_the_one_home_assistant_runs - AssertionError: Home Assistant moved to another zwave-js-server-python: che...
= 1 failed, 46038 passed, 2 skipped, 1 xfailed, 2958 warnings in 795.96s (0:13:15) =</pre>
