From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.3 -> 18.2.4
Date: Thu, 01 Nov 2018 17:03:01 +0000
Message-ID: <49597.c435110480@nixpkgs.nixlore.dev>
In-Reply-To: <49597@nixpkgs.nixlore.dev>
References: <49597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49597#issuecomment-435110480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49597&attempt_id=06e718d4-4c89-48fd-8a3b-89f08006ce01)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/yinlzvw6az2daa5995h6cdricpqzzk6b-libvdpau-1.1.1/lib
patching script interpreter paths in /nix/store/yinlzvw6az2daa5995h6cdricpqzzk6b-libvdpau-1.1.1
checking for references to /build in /nix/store/yinlzvw6az2daa5995h6cdricpqzzk6b-libvdpau-1.1.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/d9a40jp3cc4s4ifcvvb3ggfwvh7nn2cn-libvdpau-1.1.1-dev
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d9a40jp3cc4s4ifcvvb3ggfwvh7nn2cn-libvdpau-1.1.1-dev/lib
patching script interpreter paths in /nix/store/d9a40jp3cc4s4ifcvvb3ggfwvh7nn2cn-libvdpau-1.1.1-dev
checking for references to /build in /nix/store/d9a40jp3cc4s4ifcvvb3ggfwvh7nn2cn-libvdpau-1.1.1-dev...
cannot build derivation '/nix/store/9y4gygmhxwnkyvq55wmnln9zf3n1xfc8-mesa-noglu-18.2.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9y4gygmhxwnkyvq55wmnln9zf3n1xfc8-mesa-noglu-18.2.4.drv' failed
```
