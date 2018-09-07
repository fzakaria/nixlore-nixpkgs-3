From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.5.0 -> 3.5.1
Date: Fri, 07 Sep 2018 04:37:18 +0000
Message-ID: <46276.c419320175@nixpkgs.nixlore.dev>
In-Reply-To: <46276@nixpkgs.nixlore.dev>
References: <46276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46276#issuecomment-419320175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46276&attempt_id=a78ac93e-cb02-4db2-921e-3f4802927f90)

Attempted: gzdoom

Partial log (click to expand)
```
/build/source/build/gzdoom.pk3 contains 627 files (updated 627)
[100%] Built target gzdoom_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k5bdgq265zhgcm7ykb74k85s0m13156a-gzdoom-3.5.1
shrinking /nix/store/k5bdgq265zhgcm7ykb74k85s0m13156a-gzdoom-3.5.1/lib/gzdoom/gzdoom
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k5bdgq265zhgcm7ykb74k85s0m13156a-gzdoom-3.5.1/lib  /nix/store/k5bdgq265zhgcm7ykb74k85s0m13156a-gzdoom-3.5.1/bin
patching script interpreter paths in /nix/store/k5bdgq265zhgcm7ykb74k85s0m13156a-gzdoom-3.5.1
checking for references to /build in /nix/store/k5bdgq265zhgcm7ykb74k85s0m13156a-gzdoom-3.5.1...
```
