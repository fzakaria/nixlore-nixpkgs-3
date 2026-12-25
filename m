From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: remove marshmallow override
Date: Fri, 25 Dec 2026 13:14:43 +0000
Message-ID: <607168.c8067216661@nixpkgs.nixlore.dev>
In-Reply-To: <607168@nixpkgs.nixlore.dev>
References: <607168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607168#issuecomment-8067216661
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225131443.zj-37Iih5nGpRvJjPma5pYr64mn3NjAyjq9Nq36tOVs@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607168`
Commit: `085a0d222003cf0adb420f7db7cdb42c356f5910`

---
### `x86_64-linux`

  ✅ 5 packages built:

- esphome
- esphome-device-builder
- meshtasticd
- platformio (platformio-chrootenv)
- platformio-core

---
### `aarch64-linux`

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
<pre>ERROR tests/test_libretiny_board_pins.py::test_catalog_generates_unmanifested_libretiny_board - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_nrf52_board_pins.py::test_catalog_generates_nrf52_boards - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_nrf52_board_pins.py::test_nrf52_does_not_steal_rp2040_itsybitsy - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_nrf52_board_pins.py::test_nrf52_id_clash_logs_warning - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_rp2040_board_pins.py::test_catalog_generates_unmanifested_rp2040_board - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_rp2040_board_pins.py::test_dedup_keeps_hand_curated_manifest - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_donor.py::test_pinless_board_inherits_the_generic_donor_table[4moms_mamaroo_4-generic-esp32c3] - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_donor.py::test_pinless_board_inherits_the_generic_donor_table[esp32-generic-bluetooth-proxy-generic-esp32] - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_donor.py::test_pinless_board_inherits_the_generic_donor_table[esp32-generic-c3-bluetooth-proxy-generic-esp32c3] - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_donor.py::test_pinless_board_inherits_the_generic_donor_table[esp32-generic-c6-bluetooth-proxy-generic-esp32c6] - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_donor.py::test_pinless_board_inherits_the_generic_donor_table[esp32-generic-s3-bluetooth-proxy-generic-esp32s3] - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_donor.py::test_pinless_board_inherits_the_generic_donor_table[levoit_core_300s-generic-esp32] - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_donor.py::test_pins_from_wires_the_atom_proxies[m5stack-atom-lite-bluetooth-proxy-m5stack-atom-lite] - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_donor.py::test_pins_from_wires_the_atom_proxies[m5stack-atom-s3-bluetooth-proxy-m5stack-atoms3] - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_donor.py::test_curated_pins_are_never_overwritten - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_occupancy.py::test_m5stickc_plus_offers_free_pins - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_single.py::test_single_board_emit_matches_full_index_and_featured - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_single.py::test_single_board_writes_only_the_target_body - Failed: Timeout (&gt;30.0s) from pytest-timeout.
ERROR tests/test_sync_boards_single.py::test_emit_single_board_unknown_id_raises - Failed: Timeout (&gt;30.0s) from pytest-timeout.
= 29 failed, 10005 passed, 25 skipped, 576 warnings, 28 errors in 1434.10s (0:23:54) =</pre>
