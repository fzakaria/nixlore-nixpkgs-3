From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtensorflow: 1.9.0 -> 1.10.0
Date: Sat, 25 Aug 2018 07:52:18 +0000
Message-ID: <45564.c415950635@nixpkgs.nixlore.dev>
In-Reply-To: <45564@nixpkgs.nixlore.dev>
References: <45564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45564#issuecomment-415950635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45564&attempt_id=d07985d1-f59f-47c8-85e7-54380f9ca97e)

Attempted: haskellPackages.tensorflow

Partial log (click to expand)
```
installing
Installing library in /nix/store/888yvzjdcpdjc4sy59zvxbxh1xql4ipb-tensorflow-proto-0.2.0.0/lib/ghc-8.4.3/tensorflow-proto-0.2.0.0
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/888yvzjdcpdjc4sy59zvxbxh1xql4ipb-tensorflow-proto-0.2.0.0/lib
patching script interpreter paths in /nix/store/888yvzjdcpdjc4sy59zvxbxh1xql4ipb-tensorflow-proto-0.2.0.0
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/14wkgy5gpcjz7h7q5fg91nhrqvp15dhh-tensorflow-proto-0.2.0.0-doc
cannot build derivation '/nix/store/4hnx3s0bx6yq7x7y2sbzjwpkqlj08dj0-tensorflow-0.2.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4hnx3s0bx6yq7x7y2sbzjwpkqlj08dj0-tensorflow-0.2.0.0.drv' failed
```
