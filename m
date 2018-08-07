From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update to tensorflow 1.9
Date: Tue, 07 Aug 2018 11:56:17 +0000
Message-ID: <44599.c411030966@nixpkgs.nixlore.dev>
In-Reply-To: <44599@nixpkgs.nixlore.dev>
References: <44599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44599#issuecomment-411030966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44599&attempt_id=570c0ff2-82c8-43a7-bfb0-265d0a0fe12a)

Attempted: python2.pkgs.tensorflow, python3.pkgs.tensorflow, python2.pkgs.tensorflow-tensorboard, python.pkgs.tensorflow-tensorboard

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
building
installing
/build/dist /build
tensorflow-1.9.0-cp27-none-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/ysqamjsq794zylymwpi0pbrkjgwvzmlw-python2.7-tensorflow-1.9.0.drv' failed with exit code 1
tensorflow-1.9.0-cp36-cp36m-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/85x91zcp99ij0l3q13pzvwpva0rlj4id-python3.6-tensorflow-1.9.0.drv' failed with exit code 1
error: build of '/nix/store/85x91zcp99ij0l3q13pzvwpva0rlj4id-python3.6-tensorflow-1.9.0.drv', '/nix/store/ysqamjsq794zylymwpi0pbrkjgwvzmlw-python2.7-tensorflow-1.9.0.drv' failed
```
