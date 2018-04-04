From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.zfsUnstable: 2018-02-02 -> 2018-04-04
Date: Wed, 04 Apr 2018 14:57:05 +0000
Message-ID: <38434.c378630363@nixpkgs.nixlore.dev>
In-Reply-To: <38434@nixpkgs.nixlore.dev>
References: <38434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38434#issuecomment-378630363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38434&attempt_id=ff6108ff-5f16-45cd-9842-80a931483714)

Attempted: linuxPackages_4_16.zfsUnstable, linuxPackages_latest_xen_dom0_hardened.splUnstable, linuxPackages_hardened.splUnstable, linuxPackages.zfsUnstable, linuxPackages_latest_xen_dom0.splUnstable

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages_la

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dldyrp3y01zx854w40sig5wsgxpmrgqq-zfs-kernel-2018-04-04-4.14.32
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dldyrp3y01zx854w40sig5wsgxpmrgqq-zfs-kernel-2018-04-04-4.14.32/lib  /nix/store/dldyrp3y01zx854w40sig5wsgxpmrgqq-zfs-kernel-2018-04-04-4.14.32/libexec
patching script interpreter paths in /nix/store/dldyrp3y01zx854w40sig5wsgxpmrgqq-zfs-kernel-2018-04-04-4.14.32
checking for references to /build in /nix/store/dldyrp3y01zx854w40sig5wsgxpmrgqq-zfs-kernel-2018-04-04-4.14.32...
/nix/store/6l30angzpjjka7rhl67i0ck8plwfls5z-zfs-kernel-2018-04-04-4.16
/nix/store/9qdlqrlms053jlk7qv9cswrzbsiwm1kx-spl-2018-03-09-4.16
/nix/store/0qlpc25011dbnravj2hx128pc5hsa5ww-spl-2018-03-09-4.14.32
/nix/store/dldyrp3y01zx854w40sig5wsgxpmrgqq-zfs-kernel-2018-04-04-4.14.32
/nix/store/yykx3qbdb0by957dpnlwzlkxs8w35yj0-spl-2018-03-09-4.16
```
