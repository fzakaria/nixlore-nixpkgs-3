From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.litex, python3Packages.litedram: init at 2026.08
Date: Thu, 31 Dec 2026 18:31:48 +0000
Message-ID: <590718.c8262329626@nixpkgs.nixlore.dev>
In-Reply-To: <590718@nixpkgs.nixlore.dev>
References: <590718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590718#issuecomment-8262329626
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590718`
Commit: `ceb7d498f8d329dd418466f04980cdf58c2d107f`

---
### `x86_64-linux`

  ✅ 4 packages built:

- python314Packages.litex
- python313Packages.litex
- python314Packages.litedram
- python313Packages.litedram

---
### `aarch64-linux`

  ✅ 4 packages built:

- python313Packages.litex
- python313Packages.litedram
- python314Packages.litex
- python314Packages.litedram

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- python314Packages.litex
- python314Packages.litedram
- python313Packages.litedram
- python313Packages.litex

---

python314Packages.litex
<pre>=========================== short test summary info ============================
FAILED test/software/test_bios_boot.py::test_bios_boot_helpers_host_coverage - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_boot.py::test_bios_flashboot_host_coverage - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_boot.py::test_bios_storage_loads[sdcard-CSR_SDCARD_BASE] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_boot.py::test_bios_storage_loads[sata-CSR_SATA_SECTOR2MEM_BASE] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_commands.py::test_checked_unsigned_arguments - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_commands.py::test_memory_and_flash_arguments - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_commands.py::test_dispatch_help_and_completion - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_console.py::test_bios_readline_host_coverage - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_console.py::test_lite_console_controls_and_bounds - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_network.py::test_liteeth_tftp_receive_bounds_host_coverage - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_network.py::test_liteeth_arp_cache_update_host_coverage - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_litedram_accessors.py::test_delay_reset_and_scan[False-False] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_litedram_accessors.py::test_delay_reset_and_scan[False-True] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_litedram_accessors.py::test_delay_reset_and_scan[True-False] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_litedram_accessors.py::test_delay_reset_and_scan[True-True] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_spisdcard.py::test_spi_transfer_failures_reach_storage_callers - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_timeout.py::test_nested_deadlines_and_counter_wrap[False] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_timeout.py::test_nested_deadlines_and_counter_wrap[True] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
= 18 failed, 1350 passed, 5 skipped, 10 deselected, 62106 warnings in 291.86s (0:04:51) =</pre>

python313Packages.litex
<pre>=========================== short test summary info ============================
FAILED test/software/test_bios_boot.py::test_bios_boot_helpers_host_coverage - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_boot.py::test_bios_flashboot_host_coverage - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_boot.py::test_bios_storage_loads[sdcard-CSR_SDCARD_BASE] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_boot.py::test_bios_storage_loads[sata-CSR_SATA_SECTOR2MEM_BASE] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_commands.py::test_checked_unsigned_arguments - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_commands.py::test_memory_and_flash_arguments - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_commands.py::test_dispatch_help_and_completion - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_console.py::test_bios_readline_host_coverage - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_console.py::test_lite_console_controls_and_bounds - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_network.py::test_liteeth_tftp_receive_bounds_host_coverage - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_bios_network.py::test_liteeth_arp_cache_update_host_coverage - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_litedram_accessors.py::test_delay_reset_and_scan[False-False] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_litedram_accessors.py::test_delay_reset_and_scan[False-True] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_litedram_accessors.py::test_delay_reset_and_scan[True-False] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_litedram_accessors.py::test_delay_reset_and_scan[True-True] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_spisdcard.py::test_spi_transfer_failures_reach_storage_callers - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_timeout.py::test_nested_deadlines_and_counter_wrap[False] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
FAILED test/software/test_timeout.py::test_nested_deadlines_and_counter_wrap[True] - FileNotFoundError: [Errno 2] No such file or directory: &#x27;gcc&#x27;
= 18 failed, 1350 passed, 5 skipped, 10 deselected, 62109 warnings in 510.30s (0:08:30) =</pre>
