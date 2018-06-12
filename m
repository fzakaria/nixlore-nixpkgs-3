From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: repair postFixup phase
Date: Tue, 12 Jun 2018 09:38:26 +0000
Message-ID: <41878.c396529533@nixpkgs.nixlore.dev>
In-Reply-To: <41878@nixpkgs.nixlore.dev>
References: <41878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41878#issuecomment-396529533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41878&attempt_id=b4310e40-7df6-410e-85f0-ecd7f5a6f3a0)

Attempted: python.pkgs.tensorflow, python3.pkgs.tensorflow

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
building
installing
/build/dist /build
tensorflow-1.7.1-cp27-none-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/xm1c9h359p0l1ix846d23fd4lw6k200f-python2.7-tensorflow-1.7.1.drv' failed with exit code 1
tensorflow-1.7.1-cp36-cp36m-linux_x86_64.whl is not a supported wheel on this platform.
builder for '/nix/store/9ciwfn67pwz80hhk8wpdmh76vbdl8pzk-python3.6-tensorflow-1.7.1.drv' failed with exit code 1
error: build of '/nix/store/9ciwfn67pwz80hhk8wpdmh76vbdl8pzk-python3.6-tensorflow-1.7.1.drv', '/nix/store/xm1c9h359p0l1ix846d23fd4lw6k200f-python2.7-tensorflow-1.7.1.drv' failed
```
