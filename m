From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Fri, 11 May 2018 19:07:13 +0000
Message-ID: <33835.c388457840@nixpkgs.nixlore.dev>
In-Reply-To: <33835@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#issuecomment-388457840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33835&attempt_id=12f1038c-1723-4221-a6c9-9ae8f9a41b43)

Attempted: maxscale

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fcmqkl37i0x2dcaxk7bc3ykkm73m1432-libui-3.1a
shrinking /nix/store/fcmqkl37i0x2dcaxk7bc3ykkm73m1432-libui-3.1a/lib/libui.so.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fcmqkl37i0x2dcaxk7bc3ykkm73m1432-libui-3.1a/lib
patching script interpreter paths in /nix/store/fcmqkl37i0x2dcaxk7bc3ykkm73m1432-libui-3.1a
checking for references to /build in /nix/store/fcmqkl37i0x2dcaxk7bc3ykkm73m1432-libui-3.1a...
cannot build derivation '/nix/store/q3brzkabfdz9q5bqy5w4hhnv7j6znjzj-maxscale-2.1.16.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q3brzkabfdz9q5bqy5w4hhnv7j6znjzj-maxscale-2.1.16.drv' failed
```
