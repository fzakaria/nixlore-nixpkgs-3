From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.zfsUnstable: 2018-02-02 -> 2018-04-04
Date: Wed, 04 Apr 2018 16:09:43 +0000
Message-ID: <38434.c378656463@nixpkgs.nixlore.dev>
In-Reply-To: <38434@nixpkgs.nixlore.dev>
References: <38434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38434#issuecomment-378656463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38434&attempt_id=db9e4926-42e9-4f05-830e-ee3568f5e630)

Attempted: linuxPackages_4_16.zfsUnstable, linuxPackages_latest_xen_dom0_hardened.splUnstable, linuxPackages_hardened.splUnstable, linuxPackages.zfsUnstable, linuxPackages_latest_xen_dom0.splUnstable, linuxPackages_latest_xen_dom0.zfsUnstable, linuxPackages_4_4.zfsUnstable, linuxPackages_samus_4_12.splUnstable, linuxPackages_4_15.splUnstable, linuxPackages_copperhead_hardened.splUnstable, linuxPackages_4_16.splUnstable, linuxPackages_testing_bcachefs.splUnstable, linuxPackages_xen_dom0.zfsUnstable, linuxPackages_copperhead_hardened.zfsUnstable, linuxPackages_xen_dom0_hardened.zfsUnstable, linuxPackages.splUnstable, linuxPackages_4_4.splUnstable, linuxPackages_samus_4_12.zfsUnstable, linuxPackages_latest_hardened.splUnstable, linuxPackages_latest_xen_dom0_hardened.zfsUnstable, linuxPackages_testing_bcachefs.zfsUnstable, linuxPackages_4_15.zfsUnstable, linuxPackages_hardened.zfsUnstable, linuxPackages_xen_dom0.splUnstable, linuxPackages_4_9.splUnstable, linuxPackages_xen_dom0_hardened.splUnstable, linuxPackages_4_9.zfsUnstable, zfsUnstable, linuxPackages_latest_hardened.zfsUnstable

Partial log (click to expand)
```
/nix/store/f1higswvvzcxrzknkr2296s4nl4qg6jn-zfs-user-2018-04-04-lib/libexec/zfs/zpool.d/off_ucor: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/f1higswvvzcxrzknkr2296s4nl4qg6jn-zfs-user-2018-04-04-lib/libexec/zfs/zpool.d/defect: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/f1higswvvzcxrzknkr2296s4nl4qg6jn-zfs-user-2018-04-04-lib/libexec/zfs/zpool.d/label: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/f1higswvvzcxrzknkr2296s4nl4qg6jn-zfs-user-2018-04-04-lib/libexec/zfs/zpool.d/slaves: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-zfs-user-2018-04-04.drv-0 in /nix/store/f1higswvvzcxrzknkr2296s4nl4qg6jn-zfs-user-2018-04-04-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/jqrg5ig9pr1bazm78zmk5sbrz5xc4hgj-zfs-user-2018-04-04-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jqrg5ig9pr1bazm78zmk5sbrz5xc4hgj-zfs-user-2018-04-04-dev/lib 
patching script interpreter paths in /nix/store/jqrg5ig9pr1bazm78zmk5sbrz5xc4hgj-zfs-user-2018-04-04-dev
checking for references to /tmp/nix-build-zfs-user-2018-04-04.drv-0 in /nix/store/jqrg5ig9pr1bazm78zmk5sbrz5xc4hgj-zfs-user-2018-04-04-dev...
```
