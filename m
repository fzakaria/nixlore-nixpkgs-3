From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-otbr-api: 3.2.0 -> 3.3.0
Date: Sat, 26 Dec 2026 15:09:40 +0000
Message-ID: <607590.c8096187548@nixpkgs.nixlore.dev>
In-Reply-To: <607590@nixpkgs.nixlore.dev>
References: <607590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607590#issuecomment-8096187548
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607590`
Commit: `638c8e7b33997ba6893fb1aef9021290299188ae`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- home-assistant-custom-components.spook

  ✅ 5 packages built:

- python314Packages.python-otbr-api
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.otbr
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.thread

---

home-assistant-custom-components.spook
<pre>tests/ectoplasms/spook/test_settings_websocket.py::test_an_administrator_sets_a_browser_tab_title_and_icon
tests/frontend/test_browser_tab.py::test_an_uploaded_icon_is_the_icon_of_the_app
  /nix/store/bfmkmi73g8nqxc9ryg8kwcdmblj4gcdh-homeassistant-2026.12.3/lib/python3.14/site-packages/homeassistant/components/http/auth.py:147: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_USER] = refresh_token.user

tests/ectoplasms/lovelace/repairs/test_hacsfiles_is_local_community.py::test_hacsfiles_and_local_community_serve_the_same_file
tests/ectoplasms/http/services/test_unban_ip.py::test_a_request_from_the_address_is_let_in_again
tests/ectoplasms/spook/test_settings_websocket.py::test_an_administrator_sets_a_browser_tab_title_and_icon
tests/frontend/test_browser_tab.py::test_an_uploaded_icon_is_the_icon_of_the_app
  /nix/store/bfmkmi73g8nqxc9ryg8kwcdmblj4gcdh-homeassistant-2026.12.3/lib/python3.14/site-packages/homeassistant/components/http/auth.py:148: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_REFRESH_TOKEN_ID] = refresh_token.id

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
342 snapshots passed.
=========================== short test summary info ============================
FAILED tests/xray/links/test_zwave_js.py::test_the_library_is_the_one_home_assistant_runs - AssertionError: Home Assistant moved to another zwave-js-server-python: che...
= 1 failed, 46038 passed, 2 skipped, 1 xfailed, 2980 warnings in 308.91s (0:05:08) =</pre>
