From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Thu, 17 Dec 2026 18:14:42 +0000
Message-ID: <601905.c7816054759@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#issuecomment-7816054759
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `npb` result for [#601905](https://github.com/NixOS/nixpkgs/pull/601905)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50050281659/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 5a61863b37b94f0e0e165e861c7bb755a3381fa6 → bff4be5cdb0bcb8be928202e7f15ba87d9fd647c (`aarch64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux --base 5a61863b37b94f0e0e165e861c7bb755a3381fa6 --head bff4be5cdb0bcb8be928202e7f15ba87d9fd647c
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ❌ · 10 packages (5 unique)
- `bcachefs-tools.tests.smoke-test` = `linuxPackages.bcachefs.tests.smoke-test` = `linuxPackages_latest.bcachefs.tests.smoke-test` = `linuxKernel.packages.linux_7_3.bcachefs.tests.smoke-test` = `linuxKernel.packages.linux_6_18.bcachefs.tests.smoke-test`
- `tests.testers.lycheeLinkCheck.network`
- `tests.testers.nixosTest-example`
- `tests.testers.runNixOSTest-example` = `tests.testers.runNixOSTest-extendNixOS`
- `tests.trivial-builders.references`

❌ → ❌ · 5 packages
- `nixos-install-tools.tests.nixos-tests.fullDiskEncryption`
- `nixos-install-tools.tests.nixos-tests.gptAutoRoot`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrub`
- `nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot`

✅ → ✅ · 14 packages (11 unique)
- `bcachefs-tools`
- `calamares-nixos` = `calamares.tests.calamares-nixos`
- `calamares`
- `gparted-full`
- `kdePackages.kpmcore`
- `kdePackages.partitionmanager`
- `linuxPackages.bcachefs` = `linuxKernel.packages.linux_6_18.bcachefs`
- `linuxPackages_latest.bcachefs` = `linuxKernel.packages.linux_7_3.bcachefs`
- `nixos-install-tools.tests.nixos-install-help`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

---
