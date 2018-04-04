From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.zfsUnstable: 2018-02-02 -> 2018-04-04
Date: Wed, 04 Apr 2018 14:44:24 +0000
Message-ID: <38434.c378625442@nixpkgs.nixlore.dev>
In-Reply-To: <38434@nixpkgs.nixlore.dev>
References: <38434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38434#issuecomment-378625442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38434&attempt_id=79cd17af-8536-4f84-8b0b-46f8fb6c1bf6)

Attempted: linuxPackages_4_16.zfsUnstable, linuxPackages_latest_xen_dom0_hardened.splUnstable, linuxPackages_hardened.splUnstable, linuxPackages.zfsUnstable, linuxPackages_latest_xen_dom0.splUnstable

The following builds were skipped because they don't evaluate on x86_64-linux: linuxPackages_la

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x8jy61xlvw6m40j6s1vhr3fqdzpiz104-zfs-kernel-2018-04-04-4.16
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x8jy61xlvw6m40j6s1vhr3fqdzpiz104-zfs-kernel-2018-04-04-4.16/lib  /nix/store/x8jy61xlvw6m40j6s1vhr3fqdzpiz104-zfs-kernel-2018-04-04-4.16/libexec
patching script interpreter paths in /nix/store/x8jy61xlvw6m40j6s1vhr3fqdzpiz104-zfs-kernel-2018-04-04-4.16
checking for references to /tmp/nix-build-zfs-kernel-2018-04-04-4.16.drv-0 in /nix/store/x8jy61xlvw6m40j6s1vhr3fqdzpiz104-zfs-kernel-2018-04-04-4.16...
/nix/store/x8jy61xlvw6m40j6s1vhr3fqdzpiz104-zfs-kernel-2018-04-04-4.16
/nix/store/jal9xjxyw9328xvrb45yilzvdw4l9l1q-spl-2018-03-09-4.16
/nix/store/nix4i699pjgj96bcg6b0pw1kyd3xg046-spl-2018-03-09-4.14.32
/nix/store/7amisrv8336v0r0g1khzy2xzmgw6l003-zfs-kernel-2018-04-04-4.14.32
/nix/store/h4yaz7qajb045v10l06fxpkf9l1azkqa-spl-2018-03-09-4.16
```
