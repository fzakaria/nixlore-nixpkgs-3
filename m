From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: substituteInPlace -> pythonRelaxBuildSystem for poetry-core
Date: Sun, 27 Dec 2026 01:28:03 +0000
Message-ID: <607841.c8108660421@nixpkgs.nixlore.dev>
In-Reply-To: <607841@nixpkgs.nixlore.dev>
References: <607841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607841#issuecomment-8108660421
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607841`
Commit: `a76aa6ee06313a285f3d601ad9ac4c22a90425e7`

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- python314Packages.aioambient
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.ambient_station

  ✅ 6 packages built:

- python314Packages.aioguardian
- python314Packages.python-melcloud
- python314Packages.python-snoo
- tests.home-assistant-components.guardian
- tests.home-assistant-components.melcloud
- tests.home-assistant-components.snoo

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- python314Packages.aioambient

  ✅ 3 packages built:

- python314Packages.aioguardian
- python314Packages.python-melcloud
- python314Packages.python-snoo

---

python314Packages.aioambient
<pre>    _preprocess_async_fixtures(collector, _HOLDER)
/nix/store/z4ypd3jw1ndjlf49a4x545vrvfwxlbwm-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:251: in _preprocess_async_fixtures
    for fixtures in fixturemanager._arg2fixturedefs.values():
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;. Did you mean: &#x27;_arg2node2fixturedefs&#x27;?
=============================== warnings summary ===============================
../../nix/store/z4ypd3jw1ndjlf49a4x545vrvfwxlbwm-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14
../../nix/store/z4ypd3jw1ndjlf49a4x545vrvfwxlbwm-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14
  /nix/store/z4ypd3jw1ndjlf49a4x545vrvfwxlbwm-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14: DeprecationWarning: &#x27;asyncio.AbstractEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    from asyncio import AbstractEventLoop, AbstractEventLoopPolicy

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_api.py - AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;...
ERROR tests/test_climate_utils.py - AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;...
ERROR tests/test_open_api.py - AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;...
ERROR tests/test_util.py - AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;...
ERROR tests/test_websocket.py - AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;...
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 warnings, 5 errors in 0.30s =========================</pre>

---

python314Packages.aioambient
<pre>    _preprocess_async_fixtures(collector, _HOLDER)
/nix/store/610kh3j8cz8d9l456wi8jba764y4a83a-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:251: in _preprocess_async_fixtures
    for fixtures in fixturemanager._arg2fixturedefs.values():
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;. Did you mean: &#x27;_arg2node2fixturedefs&#x27;?
=============================== warnings summary ===============================
../../../../../store/610kh3j8cz8d9l456wi8jba764y4a83a-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14
../../../../../store/610kh3j8cz8d9l456wi8jba764y4a83a-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14
  /nix/store/610kh3j8cz8d9l456wi8jba764y4a83a-python3.14-pytest-asyncio-0.26.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:14: DeprecationWarning: &#x27;asyncio.AbstractEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    from asyncio import AbstractEventLoop, AbstractEventLoopPolicy

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_api.py - AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;...
ERROR tests/test_climate_utils.py - AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;...
ERROR tests/test_open_api.py - AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;...
ERROR tests/test_util.py - AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;...
ERROR tests/test_websocket.py - AttributeError: &#x27;FixtureManager&#x27; object has no attribute &#x27;_arg2fixturedefs&#x27;...
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 warnings, 5 errors in 0.80s =========================</pre>
