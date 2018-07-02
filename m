From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.tensorflow-tensorboard: 1.7.0 -> 1.9.0
Date: Mon, 02 Jul 2018 22:00:12 +0000
Message-ID: <42783.c401951015@nixpkgs.nixlore.dev>
In-Reply-To: <42783@nixpkgs.nixlore.dev>
References: <42783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42783#issuecomment-401951015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42783&attempt_id=d2782422-cd91-4fef-b3a8-ed3f0a500470)

Attempted: python3.pkgs.tensorflow

Partial log (click to expand)
```
unpacking sources
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
installing
/build/dist /build
tensorflow-1.7.1-cp36-cp36m-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/yapgfz86c1sg647aa1b56l8yp9dvkgl7-python3.6-tensorflow-1.7.1.drv' failed with exit code 1
error: build of '/nix/store/yapgfz86c1sg647aa1b56l8yp9dvkgl7-python3.6-tensorflow-1.7.1.drv' failed
```
