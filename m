From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pcsx2: init at 1.4.0
Date: Fri, 26 Feb 2016 09:43:04 +0000
Message-ID: <13479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13479
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): built on linux x86_64 via callPackage_i686 (pcsx2 is 32bit only)
- [x] Tested compilation of all pkgs that depend on this change.
- [x] Tested execution of binary products - yes :)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

This adds pcsx2 a Playstation 2 emulator. Please note that while its source is licensed under LGPLv3+ some of its content might not. This expression does not use any of the 3rd party libraries, however the state of some additional community contributed files (cheats, performance/widescreen fixes) is not clear, see https://github.com/PCSX2/pcsx2/issues/950. That's why I have chosen `license.free` once the issue is resolved I will change it regardingly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13479
base-commit: 20682386ca01d2687addb725860c8855417a9e09
