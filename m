From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythia: 8.226 -> 8.235, enable lhapdf6 plugin
Date: Thu, 26 Apr 2018 22:46:59 +0000
Message-ID: <39577.c384811926@nixpkgs.nixlore.dev>
In-Reply-To: <39577@nixpkgs.nixlore.dev>
References: <39577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39577#issuecomment-384811926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39577&attempt_id=206cb794-7eb1-4853-a0d2-2e4ba49f6dfe)

Attempted: pythia, sacrifice

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-sacrifice-1.0.0.drv-0/Sacrifice-1.0.0'
make[1]: Leaving directory '/private/tmp/nix-build-sacrifice-1.0.0.drv-0/Sacrifice-1.0.0'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7w89q9zcixqnbjm4cz2y5a6i291hj40i-sacrifice-1.0.0/lib  /nix/store/7w89q9zcixqnbjm4cz2y5a6i291hj40i-sacrifice-1.0.0/bin
patching script interpreter paths in /nix/store/7w89q9zcixqnbjm4cz2y5a6i291hj40i-sacrifice-1.0.0
/nix/store/lqi4yfivkrhacmm6vsdc2yd7k30fxba6-pythia-8.235
/nix/store/7w89q9zcixqnbjm4cz2y5a6i291hj40i-sacrifice-1.0.0
```
