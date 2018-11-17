From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: backport 0.27-rc1 to 18.09
Date: Sat, 17 Nov 2018 13:58:16 +0000
Message-ID: <50497.c439618950@nixpkgs.nixlore.dev>
In-Reply-To: <50497@nixpkgs.nixlore.dev>
References: <50497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50497#issuecomment-439618950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50497&attempt_id=db1e5561-c4bf-4f17-81ba-b85365dd4c93)

Attempted: exiv2

Partial log (click to expand)
```
gzipping man pages under /nix/store/0p2pxybaxzw2vc7fnwm1d4flhsbmr5j6-exiv2-0.27-rc1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0p2pxybaxzw2vc7fnwm1d4flhsbmr5j6-exiv2-0.27-rc1/lib  /nix/store/0p2pxybaxzw2vc7fnwm1d4flhsbmr5j6-exiv2-0.27-rc1/bin
patching script interpreter paths in /nix/store/0p2pxybaxzw2vc7fnwm1d4flhsbmr5j6-exiv2-0.27-rc1
checking for references to /build in /nix/store/0p2pxybaxzw2vc7fnwm1d4flhsbmr5j6-exiv2-0.27-rc1...
shrinking RPATHs of ELF executables and libraries in /nix/store/gh7pd5qsq16mpc2bp46djy0i3yc78rgq-exiv2-0.27-rc1-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gh7pd5qsq16mpc2bp46djy0i3yc78rgq-exiv2-0.27-rc1-dev
checking for references to /build in /nix/store/gh7pd5qsq16mpc2bp46djy0i3yc78rgq-exiv2-0.27-rc1-dev...
/nix/store/0p2pxybaxzw2vc7fnwm1d4flhsbmr5j6-exiv2-0.27-rc1
```
