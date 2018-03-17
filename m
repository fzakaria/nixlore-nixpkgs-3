From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: 2017.09.28 -> 2018.03.13
Date: Sat, 17 Mar 2018 19:10:20 +0000
Message-ID: <37269.c373945217@nixpkgs.nixlore.dev>
In-Reply-To: <37269@nixpkgs.nixlore.dev>
References: <37269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37269#issuecomment-373945217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37269&attempt_id=acc51c1e-615e-4d3d-90c3-456e755ce626)

Attempted: autoconf-archive

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/mkdir -p '/nix/store/7wh633wwjzaw2kd3f5r5zgv3rri77h7h-autoconf-archive-2018.03.13/share/autoconf-archive'
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 AUTHORS COPYING COPYING.EXCEPTION README '/nix/store/7wh633wwjzaw2kd3f5r5zgv3rri77h7h-autoconf-archive-2018.03.13/share/autoconf-archive'
make[2]: Leaving directory '/build/autoconf-archive-2018.03.13'
make[1]: Leaving directory '/build/autoconf-archive-2018.03.13'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7wh633wwjzaw2kd3f5r5zgv3rri77h7h-autoconf-archive-2018.03.13
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7wh633wwjzaw2kd3f5r5zgv3rri77h7h-autoconf-archive-2018.03.13
checking for references to /build in /nix/store/7wh633wwjzaw2kd3f5r5zgv3rri77h7h-autoconf-archive-2018.03.13...
/nix/store/7wh633wwjzaw2kd3f5r5zgv3rri77h7h-autoconf-archive-2018.03.13
```
