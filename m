From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpack: 3.5.0 -> 3.6.3
Date: Tue, 25 Sep 2018 14:36:35 +0000
Message-ID: <47325.c424369186@nixpkgs.nixlore.dev>
In-Reply-To: <47325@nixpkgs.nixlore.dev>
References: <47325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47325#issuecomment-424369186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47325&attempt_id=ab7445f6-36f7-4e6c-a3d3-36e030fe62f1)

Attempted: arpack

Partial log (click to expand)
```
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/private/tmp/nix-build-arpack-3.6.3.drv-0/arpack-ng-3.6.3/PARPACK'
make[2]: Leaving directory '/private/tmp/nix-build-arpack-3.6.3.drv-0/arpack-ng-3.6.3/PARPACK'
make[1]: Leaving directory '/private/tmp/nix-build-arpack-3.6.3.drv-0/arpack-ng-3.6.3/PARPACK'
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4nyhnns7rkha8lf435i50ahsqvwvfn5-arpack-3.6.3/lib
patching script interpreter paths in /nix/store/v4nyhnns7rkha8lf435i50ahsqvwvfn5-arpack-3.6.3
/nix/store/v4nyhnns7rkha8lf435i50ahsqvwvfn5-arpack-3.6.3
```
