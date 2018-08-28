From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 1.9.0 -> 1.11.0
Date: Tue, 28 Aug 2018 15:42:33 +0000
Message-ID: <45709.c416636088@nixpkgs.nixlore.dev>
In-Reply-To: <45709@nixpkgs.nixlore.dev>
References: <45709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45709#issuecomment-416636088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45709&attempt_id=2350a44f-3f5c-468a-9782-696f1e196be7)

Attempted: python3.pkgs.tensorflow, python2.pkgs.tensorflow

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
