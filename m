From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbcomp: 1.4.0 -> 1.4.2
Date: Mon, 16 Jul 2018 08:39:43 +0000
Message-ID: <43589.c405180955@nixpkgs.nixlore.dev>
In-Reply-To: <43589@nixpkgs.nixlore.dev>
References: <43589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43589#issuecomment-405180955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43589&attempt_id=5a6ce14d-7eae-4968-8389-c3d802e703e0)

Attempted: xorg.xkbcomp

Partial log (click to expand)
```
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 644 xkbcomp.pc '/nix/store/akkmqqfm87c1ydm7aniq3k75jjcdc41h-xkbcomp-1.4.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-xkbcomp-1.4.2.drv-0/xkbcomp-1.4.2'
make[1]: Leaving directory '/private/tmp/nix-build-xkbcomp-1.4.2.drv-0/xkbcomp-1.4.2'
propagating requisites
post-installation fixup
gzipping man pages under /nix/store/akkmqqfm87c1ydm7aniq3k75jjcdc41h-xkbcomp-1.4.2/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/akkmqqfm87c1ydm7aniq3k75jjcdc41h-xkbcomp-1.4.2/lib  /nix/store/akkmqqfm87c1ydm7aniq3k75jjcdc41h-xkbcomp-1.4.2/bin
patching script interpreter paths in /nix/store/akkmqqfm87c1ydm7aniq3k75jjcdc41h-xkbcomp-1.4.2
/nix/store/akkmqqfm87c1ydm7aniq3k75jjcdc41h-xkbcomp-1.4.2
```
