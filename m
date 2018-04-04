From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.zfsUnstable: 2018-02-02 -> 2018-04-04
Date: Wed, 04 Apr 2018 14:24:57 +0000
Message-ID: <38434.c378618339@nixpkgs.nixlore.dev>
In-Reply-To: <38434@nixpkgs.nixlore.dev>
References: <38434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38434#issuecomment-378618339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38434&attempt_id=c7d25020-cf69-45a4-bcda-69d6cc07e66c)

The following builds were skipped because they don't evaluate on x86_64-darwin: linuxPackages_4_16.zfsUnstable, linuxPackages_latest_xen_dom0_hardened.splUnstable, linuxPackages_hardened.splUnstable, linuxPackages.zfsUnstable, linuxPackages_latest_xen_dom0.splUnstable, linuxPackages_latest_xen_dom0.zfsUnstable, linuxPackages_4_4.zfsUnstable, linuxPackages_samus_4_12.splUnstable, linuxPackages_4_15.splUnstable, linuxPackages_copperhead_hardened.splUnstable, linuxPackages_4_16.splUnstable, linuxPackages_testing_bcachefs.splUnstable, linuxPackages_xen_dom0.zfsUnstable, linuxPackages_copperhead_hardened.zfsUnstable, linuxPackages_xen_dom0_hardened.zfsUnstable, linuxPackages.splUnstable, linuxPackages_4_4.splUnstable, linuxPackages_samus_4_12.zfsUnstable, linuxPackages_latest_hardened.splUnstable, linuxPackages_latest_xen_dom0_hardened.zfsUnstable, linuxPackages_testing_bcachefs.zfsUnstable, linuxPackages_4_15.zfsUnstable, linuxPackages_hardened.zfsUnstable, linuxPackages_xen_dom0.splUnstable, linuxPackages_4_9.splUnstable, linuxPackages_xen_dom0_hardened.splUnstable, linuxPackages_4_9.zfsUnstable, zfsUnstable, linuxPackages_latest_hardened.zfsUnstable

Partial log (click to expand)
```
while evaluating the attribute 'linux_4_16' at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/top-level/all-packages.nix[0m:13365:3:
while evaluating 'callPackageWith' at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:113:35, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/top-level/all-packages.nix[0m:13365:16:
while evaluating 'makeOverridable' at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:72:24, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:117:8:
while evaluating anonymous function at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/os-specific/linux/kernel/linux-4.16.nix[0m:1:1, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:74:12:
while evaluating 'buildLinux' at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/top-level/all-packages.nix[0m:13631:16, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/os-specific/linux/kernel/linux-4.16.nix[0m:5:1:
while evaluating 'callPackageWith' at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:113:35, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/top-level/all-packages.nix[0m:13631:23:
while evaluating 'makeOverridable' at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:72:24, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:117:8:
while evaluating anonymous function at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/os-specific/linux/kernel/generic.nix[0m:1:1, called from [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/lib/customisation.nix[0m:74:12:
assertion failed at [1m/private/var/lib/ofborg/builds/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndnd/pkgs/os-specific/linux/kernel/generic.nix[0m:45:1

```
