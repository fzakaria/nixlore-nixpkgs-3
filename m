From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: grpcio: 1.12.1 -> 1.13.0
Date: Mon, 02 Jul 2018 14:33:20 +0000
Message-ID: <42854.c401825752@nixpkgs.nixlore.dev>
In-Reply-To: <42854@nixpkgs.nixlore.dev>
References: <42854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42854#issuecomment-401825752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42854&attempt_id=5d5c030b-3734-4167-9412-8ae767e2c0b5)

Attempted: python2.pkgs.tensorflow

Partial log (click to expand)
```
unpacking sources
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
installing
/build/dist /build
tensorflow-1.7.1-cp27-none-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/1wjqlfz3blga6al72hhfq12iksfz258n-python2.7-tensorflow-1.7.1.drv' failed with exit code 1
error: build of '/nix/store/1wjqlfz3blga6al72hhfq12iksfz258n-python2.7-tensorflow-1.7.1.drv' failed
```
