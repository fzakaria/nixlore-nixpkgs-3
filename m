From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioshelly: 14.8.1 -> 14.9.0
Date: Mon, 28 Dec 2026 05:22:47 +0000
Message-ID: <608228.c8140164085@nixpkgs.nixlore.dev>
In-Reply-To: <608228@nixpkgs.nixlore.dev>
References: <608228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608228#issuecomment-8140164085
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608228`
Commit: `3ba61595737a2d115872abf5f6cce9badc5229d5`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- tests.home-assistant-components.teslemetry
- tests.home-assistant-components.snooz

  ✅ 65 packages built:

- python314Packages.aioshelly
- tests.home-assistant-components.aranet
- tests.home-assistant-components.besen
- tests.home-assistant-components.airthings_ble
- tests.home-assistant-components.bluetooth_adapters
- tests.home-assistant-components.bluetooth_le_tracker
- tests.home-assistant-components.bluemaestro
- tests.home-assistant-components.bthome
- tests.home-assistant-components.chef_iq
- tests.home-assistant-components.casper_glow
- tests.home-assistant-components.avea
- tests.home-assistant-components.dormakaba_dkey
- tests.home-assistant-components.acaia
- tests.home-assistant-components.exicom_spin_ble
- tests.home-assistant-components.eq3btsmart
- tests.home-assistant-components.fjaraskupan
- tests.home-assistant-components.eufylife_ble
- home-assistant-custom-components.bermuda
- tests.home-assistant-components.flic_button
- tests.home-assistant-components.govee_ble
- tests.home-assistant-components.husqvarna_automower_ble
- tests.home-assistant-components.gardena_bluetooth
- tests.home-assistant-components.improv_ble
- tests.home-assistant-components.ibeacon
- tests.home-assistant-components.idasen_desk
- tests.home-assistant-components.inkbird
- tests.home-assistant-components.kegtron
- tests.home-assistant-components.iron_os
- tests.home-assistant-components.keymitt_ble
- tests.home-assistant-components.kulersky
- tests.home-assistant-components.iseo_argo_ble
- tests.home-assistant-components.ld2410_ble
- tests.home-assistant-components.leaone
- tests.home-assistant-components.lamarzocco
- tests.home-assistant-components.hue_ble
- tests.home-assistant-components.melnor
- tests.home-assistant-components.led_ble
- tests.home-assistant-components.medcom_ble
- tests.home-assistant-components.mopeka
- tests.home-assistant-components.okok_scale
- tests.home-assistant-components.motionblinds_ble
- tests.home-assistant-components.private_ble_device
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.oralb
- tests.home-assistant-components.moat
- tests.home-assistant-components.rapt_ble
- tests.home-assistant-components.ruuvitag_ble
- tests.home-assistant-components.probe_plus
- tests.home-assistant-components.sensirion_ble
- tests.home-assistant-components.shelly
- tests.home-assistant-components.qingping
- tests.home-assistant-components.specialized_turbo
- tests.home-assistant-components.sensorpush
- tests.home-assistant-components.opendisplay
- tests.home-assistant-components.switchbot
- tests.home-assistant-components.steamvr_base_station
- tests.home-assistant-components.tile_ble
- tests.home-assistant-components.thermopro
- tests.home-assistant-components.thermobeacon
- tests.home-assistant-components.tilt_ble
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.zeroconf
- tests.home-assistant-components.sensorpro
- tests.home-assistant-components.victron_ble
- tests.home-assistant-components.yalexs_ble

---

tests.home-assistant-components.teslemetry
<pre>
tests/components/teslemetry/test_diagnostics.py::test_diagnostics
  /build/source/homeassistant/components/http/auth.py:147: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_USER] = refresh_token.user

tests/components/teslemetry/test_diagnostics.py::test_diagnostics
  /build/source/homeassistant/components/http/auth.py:148: NotAppKeyWarning: It is recommended to use web.RequestKey instances for keys.
  https://docs.aiohttp.org/en/stable/web_advanced.html#request-s-storage
    request[KEY_HASS_REFRESH_TOKEN_ID] = refresh_token.id

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
539 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/teslemetry/test_services.py::test_battery_services_refused_without_pairing[not_paired-dispatch_battery_power] - AssertionError: assert &#x27;Teslemetry i...der than 27.2&#x27; == &#x27;Teslemetry i...lo...
FAILED tests/components/teslemetry/test_services.py::test_battery_services_refused_without_pairing[not_paired-resume_battery_operation] - AssertionError: assert &#x27;Teslemetry i...der than 27.2&#x27; == &#x27;Teslemetry i...lo...
FAILED tests/components/teslemetry/test_services.py::test_battery_services_refused_without_pairing[unknown-dispatch_battery_power] - AssertionError: assert &#x27;Teslemetry i...der than 27.2&#x27; == &#x27;Teslemetry i...lo...
FAILED tests/components/teslemetry/test_services.py::test_battery_services_refused_without_pairing[unknown-resume_battery_operation] - AssertionError: assert &#x27;Teslemetry i...der than 27.2&#x27; == &#x27;Teslemetry i...lo...
=========== 4 failed, 827 passed, 819 warnings in 120.51s (0:02:00) ============</pre>
