From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.tensorflow-tensorboard: 1.7.0 -> 1.9.0
Date: Mon, 02 Jul 2018 21:58:48 +0000
Message-ID: <42783.c401950689@nixpkgs.nixlore.dev>
In-Reply-To: <42783@nixpkgs.nixlore.dev>
References: <42783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42783#issuecomment-401950689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42783&attempt_id=74b18c3c-3a3d-43b7-b472-54b9a37ad507)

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
builder for '/nix/store/h82pz7w63ib6kxk3yjxy78ywkl2hkk7p-python2.7-tensorflow-1.7.1.drv' failed with exit code 1
error: build of '/nix/store/h82pz7w63ib6kxk3yjxy78ywkl2hkk7p-python2.7-tensorflow-1.7.1.drv' failed
```
