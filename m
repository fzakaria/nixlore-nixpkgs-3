From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 1.4.0 -> 1.5.0
Date: Fri, 18 Dec 2026 12:38:30 +0000
Message-ID: <603847.c7840592309@nixpkgs.nixlore.dev>
In-Reply-To: <603847@nixpkgs.nixlore.dev>
References: <603847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603847#issuecomment-7840592309
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603847`
Commit: `c80292200585139e0218fbe1f41ac5853b917b14`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 88 packages built:

- appdaemon
- btrpa-scan
- gdbgui
- nixos-test-driver
- home-assistant-custom-components.sensi
- maestral
- onionshare
- onionshare-gui
- faraday-agent-dispatcher
- matrix-zulip-bridge
- angr-management
- powerhub
- python313Packages.bidict
- python313Packages.aioaudiobookshelf
- python313Packages.declinate
- python313Packages.desktop-notifier
- python313Packages.flask-socketio
- python313Packages.gehomesdk
- python313Packages.aioambient
- maestral-gui
- python313Packages.bumps
- python313Packages.locust
- python313Packages.biosppy
- ouster-cli
- python313Packages.locust-cloud
- python313Packages.item-synchronizer
- python313Packages.python-socketio
- python313Packages.pyaxencoapi
- python313Packages.rosbags
- python313Packages.nicegui
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.nicegui-highcharts
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- python313Packages.ouster-sdk
- python313Packages.maestral
- python314Packages.declinate
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- python313Packages.yalexs
- python314Packages.biosppy
- python314Packages.bumps
- python314Packages.item-synchronizer
- python314Packages.maestral
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.locust-cloud
- python314Packages.pyaxencoapi
- python314Packages.python-socketio
- python313Packages.tagoio-sdk
- python314Packages.rosbags
- python314Packages.locust
- python314Packages.tagoio-sdk
- python314Packages.ty
- python314Packages.uptime-kuma-api
- pgadmin4
- python314Packages.ouster-sdk
- python313Packages.sasmodels
- python313Packages.gekitchen
- python314Packages.gekitchen
- python314Packages.yalexs
- pgadmin4-desktopmode
- python314Packages.sasmodels
- python313Packages.reflex
- python314Packages.reflex
- ty
- vscode-extensions.astral-sh.ty
- changedetection-io
- shelfmark
- ttnn-visualizer
- tests.home-assistant-components.ambient_network
- romm
- sasview
- tests.home-assistant-components.ambient_station
- tests.home-assistant-components.myneomitis
- home-assistant-custom-components.homewhiz
- owocr
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.home-assistant-components.yale
- tests.home-assistant-components.august
- tests.testers.lycheeLinkCheck.network
- music-assistant
- open-webui

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 87 packages built:

- gdbgui
- appdaemon
- faraday-agent-dispatcher
- btrpa-scan
- changedetection-io
- angr-management
- home-assistant-custom-components.homewhiz
- maestral
- home-assistant-custom-components.sensi
- nixos-test-driver
- maestral-gui
- matrix-zulip-bridge
- onionshare
- ouster-cli
- python313Packages.bidict
- onionshare-gui
- python313Packages.biosppy
- python313Packages.declinate
- python313Packages.desktop-notifier
- python313Packages.aioaudiobookshelf
- python313Packages.aioambient
- powerhub
- python313Packages.bumps
- python313Packages.flask-socketio
- python313Packages.nicegui
- python313Packages.locust-cloud
- python313Packages.pyaxencoapi
- python313Packages.python-socketio
- python313Packages.item-synchronizer
- python313Packages.rosbags
- python313Packages.ouster-sdk
- python313Packages.gehomesdk
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.tagoio-sdk
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- python313Packages.yalexs
- python314Packages.biosppy
- python314Packages.declinate
- python314Packages.desktop-notifier
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- python313Packages.sasmodels
- python313Packages.nicegui-highcharts
- python313Packages.maestral
- pgadmin4-desktopmode
- python314Packages.maestral
- python313Packages.locust
- pgadmin4
- python314Packages.locust-cloud
- python314Packages.nicegui
- python314Packages.python-socketio
- python314Packages.locust
- python314Packages.rosbags
- python314Packages.bumps
- python314Packages.item-synchronizer
- python314Packages.ty
- python314Packages.tagoio-sdk
- python314Packages.ouster-sdk
- python314Packages.nicegui-highcharts
- python314Packages.uptime-kuma-api
- python314Packages.pyaxencoapi
- python314Packages.yalexs
- python313Packages.reflex
- tests.home-assistant-components.ambient_network
- tests.home-assistant-components.myneomitis
- tests.home-assistant-components.ambient_station
- python313Packages.gekitchen
- python314Packages.gekitchen
- shelfmark
- python314Packages.sasmodels
- ttnn-visualizer
- ty
- vscode-extensions.astral-sh.ty
- python314Packages.reflex
- tests.home-assistant-components.yale
- tests.home-assistant-components.august
- owocr
- romm
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network
- music-assistant
- open-webui

---
### `aarch64-darwin`

  ❌ 7 packages failed to build:

- python313Packages.desktop-notifier
- python314Packages.desktop-notifier
- python313Packages.yalexs
- python314Packages.yalexs
- python313Packages.maestral
- python314Packages.maestral
- maestral

  ✅ 64 packages built:

- python313Packages.declinate
- python313Packages.bidict
- nixos-test-driver
- ouster-cli
- python313Packages.flask-socketio
- python313Packages.gehomesdk
- gdbgui
- python313Packages.aioambient
- python313Packages.aioaudiobookshelf
- python313Packages.python-socketio
- python313Packages.pyaxencoapi
- python313Packages.locust-cloud
- python313Packages.ty
- python313Packages.uptime-kuma-api
- python313Packages.tagoio-sdk
- python314Packages.aioambient
- python314Packages.aioaudiobookshelf
- python314Packages.bidict
- python313Packages.rosbags
- faraday-agent-dispatcher
- python314Packages.declinate
- python314Packages.flask-socketio
- python314Packages.gehomesdk
- appdaemon
- onionshare
- python313Packages.locust
- python314Packages.locust
- python314Packages.locust-cloud
- btrpa-scan
- python313Packages.ouster-sdk
- python314Packages.pyaxencoapi
- python314Packages.python-socketio
- python314Packages.item-synchronizer
- python314Packages.rosbags
- python314Packages.ouster-sdk
- python313Packages.item-synchronizer
- python314Packages.ty
- python314Packages.uptime-kuma-api
- python314Packages.gekitchen
- python313Packages.gekitchen
- ty
- vscode-extensions.astral-sh.ty
- powerhub
- python314Packages.tagoio-sdk
- shelfmark
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- matrix-zulip-bridge
- pgadmin4-desktopmode
- pgadmin4
- darwin.linux-builder-x86_64
- python314Packages.reflex
- python314Packages.bumps
- python314Packages.sasmodels
- python314Packages.biosppy
- python313Packages.biosppy
- python313Packages.bumps
- python313Packages.sasmodels
- python313Packages.reflex
- changedetection-io
- darwin.linux-builder
- open-webui

---

Error logs: `aarch64-darwin`

python313Packages.desktop-notifier
<pre>adding &#x27;desktop_notifier/backends/dbus.py&#x27;
adding &#x27;desktop_notifier/backends/dummy.py&#x27;
adding &#x27;desktop_notifier/backends/macos.py&#x27;
adding &#x27;desktop_notifier/backends/macos_support.py&#x27;
adding &#x27;desktop_notifier/backends/winrt.py&#x27;
adding &#x27;desktop_notifier/resources/__init__.py&#x27;
adding &#x27;desktop_notifier/resources/python.png&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/METADATA&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/WHEEL&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/top_level.txt&#x27;
adding &#x27;desktop_notifier-6.3.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built desktop_notifier-6.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for desktop_notifier-6.3.0-py3-none-any.whl
  - rubicon-objc&gt;=0.5.7 not satisfied by version 0.5.3</pre>

python313Packages.yalexs
<pre>tests/manager/test_gateway.py::test_async_authenticate_requires_validation_raises PASSED [ 24%]
tests/manager/test_gateway.py::test_async_authenticate_unknown_state_raises_invalid_auth PASSED [ 24%]
tests/manager/test_gateway.py::test_async_authenticate_august_auth_failed_maps_to_invalid_auth PASSED [ 24%]
tests/manager/test_gateway.py::test_async_authenticate_august_other_status_maps_to_cannot_connect PASSED [ 25%]
tests/manager/test_gateway.py::test_async_authenticate_client_response_401_maps_to_invalid_auth PASSED [ 25%]
tests/manager/test_gateway.py::test_async_authenticate_client_response_other_maps_to_cannot_connect PASSED [ 25%]
tests/manager/test_gateway.py::test_async_authenticate_client_error_maps_to_cannot_connect PASSED [ 25%]
tests/manager/test_gateway.py::test_async_authenticate_rate_limited_reraises PASSED [ 25%]
tests/manager/test_gateway.py::test_async_reset_authentication_removes_existing_file PASSED [ 26%]
tests/manager/test_gateway.py::test_async_reset_authentication_noop_when_missing PASSED [ 26%]
tests/manager/test_gateway.py::test_async_refresh_access_token_skipped_when_not_needed PASSED [ 26%]
tests/manager/test_gateway.py::test_async_refresh_access_token_updates_authentication PASSED [ 26%]
tests/manager/test_ratelimit.py::test_init_rate_limit PASSED             [ 26%]
tests/manager/test_socketio.py::test_subscribe_returns_remover_that_pops_callback PASSED [ 27%]
tests/manager/test_socketio.py::test_headers_uses_access_token_and_yale_global_brand PASSED [ 27%]
tests/manager/test_socketio.py::test_refresh_access_token_pulls_from_gateway PASSED [ 27%]
tests/manager/test_socketio.py::test_run_internal_wires_handlers_and_connects_to_subscriber_url PASSED [ 27%]
tests/manager/test_socketio.py::test_connect_handler_marks_connected PASSED [ 28%]
tests/manager/test_socketio.py::test_data_handler_dispatches_to_all_listeners PASSED [ 28%]
tests/manager/test_socketio.py::test_data_han</pre>

python314Packages.yalexs
<pre>  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=23, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=24, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=25, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=27, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=28, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/5xqpg4rs181wa8kzf0axlgh3zxcf05jy-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/unraisableexception.py:33: ResourceWarning: unclosed &lt;socket.socket fd=26, family=2, type=1, proto=0, laddr=(&#x27;0.0.0.0&#x27;, 0)&gt;
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback</pre>
