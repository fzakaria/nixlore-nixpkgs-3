From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 18:02:50 +0000
Message-ID: <50835.c441096516@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441096516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=99c45697-e3fb-4659-bba2-79cd6f22f491)

Attempted: pkgsCross.aarch64-multiplatform.direnv

Partial log (click to expand)
```
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vqk9nzmdhlsq19h2fdqczyanfx0kmsg8-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/vqk9nzmdhlsq19h2fdqczyanfx0kmsg8-direnv-2.17.0-bin
checking for references to /build/ in /nix/store/vqk9nzmdhlsq19h2fdqczyanfx0kmsg8-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/3fq9wyn0y7ljgm6550q652h3jpv7dq5b-direnv-2.17.0
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3fq9wyn0y7ljgm6550q652h3jpv7dq5b-direnv-2.17.0
checking for references to /build/ in /nix/store/3fq9wyn0y7ljgm6550q652h3jpv7dq5b-direnv-2.17.0...
/nix/store/vqk9nzmdhlsq19h2fdqczyanfx0kmsg8-direnv-2.17.0-bin
```
