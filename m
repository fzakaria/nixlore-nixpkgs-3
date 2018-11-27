From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grpc, pythonPackges.grpcio, pythonPackages.grpcio-tools: update to 1.16.1
Date: Tue, 27 Nov 2018 16:32:51 +0000
Message-ID: <50672.c442125083@nixpkgs.nixlore.dev>
In-Reply-To: <50672@nixpkgs.nixlore.dev>
References: <50672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50672#issuecomment-442125083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50672&attempt_id=5ee0e318-5238-4be7-a85d-7d20da659817)

Attempted: pythonPackages.tensorflow

Partial log (click to expand)
```
unpacking sources
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
installing
/build/dist /build
tensorflow-1.11.0-cp27-none-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/1gx2jphzq10qx65364hmj1n06bvh3r4b-python2.7-tensorflow-1.11.0.drv' failed with exit code 1
error: build of '/nix/store/1gx2jphzq10qx65364hmj1n06bvh3r4b-python2.7-tensorflow-1.11.0.drv' failed
```
