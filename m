From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: re-enable GOCACHE
Date: Sun, 28 Oct 2018 14:07:03 +0000
Message-ID: <49346.c433708385@nixpkgs.nixlore.dev>
In-Reply-To: <49346@nixpkgs.nixlore.dev>
References: <49346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49346#issuecomment-433708385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49346&attempt_id=a03210c0-72f7-4dd9-90d6-26fdbab34b17)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vvygqv2418nlcsr6h1vcz4nvg11fj50v-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/vvygqv2418nlcsr6h1vcz4nvg11fj50v-direnv-2.17.0-bin
checking for references to /build in /nix/store/vvygqv2418nlcsr6h1vcz4nvg11fj50v-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/l9zap3hlv39hdyq0r3hmxy8fhrzkbkvy-direnv-2.17.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l9zap3hlv39hdyq0r3hmxy8fhrzkbkvy-direnv-2.17.0
checking for references to /build in /nix/store/l9zap3hlv39hdyq0r3hmxy8fhrzkbkvy-direnv-2.17.0...
/nix/store/vvygqv2418nlcsr6h1vcz4nvg11fj50v-direnv-2.17.0-bin
```
