From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 1.9.0 -> 1.11.0
Date: Thu, 30 Aug 2018 07:21:30 +0000
Message-ID: <45709.c417216333@nixpkgs.nixlore.dev>
In-Reply-To: <45709@nixpkgs.nixlore.dev>
References: <45709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45709#issuecomment-417216333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45709&attempt_id=ec08a7e8-9846-4bc2-862d-4f1bd3cbbbf1)

Attempted: protobuf3_6, python3.pkgs.tensorflow, python2.pkgs.tensorflow, python3.pkgs.tensorflow-tensorboard, python2.pkgs.tensorflow-tensorboard

Partial log (click to expand)
```
unpacking sources
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
installing
/build/dist /build
tensorflow-1.10.1-cp36-cp36m-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/z5gvmddm4zgq3h8snad3dhmfdagq7ycy-python3.6-tensorflow-1.10.1.drv' failed with exit code 1
error: build of '/nix/store/ycsnndig14bqx42cn9rm8jlqhicm7w6y-python2.7-tensorflow-1.10.1.drv', '/nix/store/z5gvmddm4zgq3h8snad3dhmfdagq7ycy-python3.6-tensorflow-1.10.1.drv' failed
```
