From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.52 -> 21.53
Date: Thu, 26 Apr 2018 19:26:13 +0000
Message-ID: <39546.c384761738@nixpkgs.nixlore.dev>
In-Reply-To: <39546@nixpkgs.nixlore.dev>
References: <39546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39546#issuecomment-384761738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39546&attempt_id=e5b25a1d-3ec0-4ff1-88bd-37b2782d9955)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/a5f46qz0541j2jbqycbaq1y33nb356pj-hwinfo-21.53/bin/check_hd
shrinking /nix/store/a5f46qz0541j2jbqycbaq1y33nb356pj-hwinfo-21.53/bin/mk_isdnhwdb
shrinking /nix/store/a5f46qz0541j2jbqycbaq1y33nb356pj-hwinfo-21.53/lib/libhd.so.21.53
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5f46qz0541j2jbqycbaq1y33nb356pj-hwinfo-21.53/lib  /nix/store/a5f46qz0541j2jbqycbaq1y33nb356pj-hwinfo-21.53/bin
patching script interpreter paths in /nix/store/a5f46qz0541j2jbqycbaq1y33nb356pj-hwinfo-21.53
/nix/store/a5f46qz0541j2jbqycbaq1y33nb356pj-hwinfo-21.53/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/a5f46qz0541j2jbqycbaq1y33nb356pj-hwinfo-21.53/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/a5f46qz0541j2jbqycbaq1y33nb356pj-hwinfo-21.53...
/nix/store/a5f46qz0541j2jbqycbaq1y33nb356pj-hwinfo-21.53
```
