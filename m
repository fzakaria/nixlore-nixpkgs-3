From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtensorflow: 1.9.0 -> 1.10.0
Date: Sat, 25 Aug 2018 10:27:20 +0000
Message-ID: <45564.c415959518@nixpkgs.nixlore.dev>
In-Reply-To: <45564@nixpkgs.nixlore.dev>
References: <45564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45564#issuecomment-415959518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45564&attempt_id=930250be-e413-4201-a677-9d96b219c2e9)

Attempted: haskellPackages.tensorflow

Partial log (click to expand)
```
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8z2k1p0r716v3jjzx6jr9xcp0r9jih1i-haskell-src-exts-1.19.1/lib
patching script interpreter paths in /nix/store/8z2k1p0r716v3jjzx6jr9xcp0r9jih1i-haskell-src-exts-1.19.1
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/42s3i57cmnz1kyapzxsgjmjdjihn9k0j-haskell-src-exts-1.19.1-doc
cannot build derivation '/nix/store/g0l8dapls86fc2zdwjp6l6vcr9qa1nvb-proto-lens-protoc-0.2.2.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/phhcdx27yd8s75550rhm0kyw72gs3gjg-proto-lens-protobuf-types-0.2.2.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2h7fb4z717svvj9qk2mqyz2scymg8d76-tensorflow-proto-0.2.0.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5ggarbsmw9g5898ah64vrpra12g6yp6d-tensorflow-0.2.0.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/5ggarbsmw9g5898ah64vrpra12g6yp6d-tensorflow-0.2.0.0.drv' failed
```
