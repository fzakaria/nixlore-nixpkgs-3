From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 1.9.0 -> 1.11.0
Date: Mon, 15 Oct 2018 12:48:04 +0000
Message-ID: <45709.c429839867@nixpkgs.nixlore.dev>
In-Reply-To: <45709@nixpkgs.nixlore.dev>
References: <45709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45709#issuecomment-429839867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45709&attempt_id=04a9160e-1e79-4fa1-a5c0-1ae097164ad5)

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
tensorflow-1.11.0-cp36-cp36m-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/cijd4yqir9n8v9rl4vlc6j8jyj6nz6pm-python3.6-tensorflow-1.11.0.drv' failed with exit code 1
error: build of '/nix/store/cijd4yqir9n8v9rl4vlc6j8jyj6nz6pm-python3.6-tensorflow-1.11.0.drv', '/nix/store/sdwzgiz6zyfxrs2i6pqaghzp2hwd8r1w-python2.7-tensorflow-1.11.0.drv' failed
```
