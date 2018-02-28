From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb: 4.0.2 -> 5.0.0
Date: Wed, 28 Feb 2018 02:39:46 +0000
Message-ID: <35943.c369101720@nixpkgs.nixlore.dev>
In-Reply-To: <35943@nixpkgs.nixlore.dev>
References: <35943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35943#issuecomment-369101720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35943&attempt_id=1b820b31-7d6f-45b2-a53c-b47fe63ea70f)

Partial log (click to expand)
```
    popd > /dev/null
Copied libopenvdb to /nix/store/6shm8j674fk7290pb838wy9df9r42ydh-openvdb-5.0.0/lib
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6shm8j674fk7290pb838wy9df9r42ydh-openvdb-5.0.0
shrinking /nix/store/6shm8j674fk7290pb838wy9df9r42ydh-openvdb-5.0.0/lib/libopenvdb.so.5.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6shm8j674fk7290pb838wy9df9r42ydh-openvdb-5.0.0/lib 
patching script interpreter paths in /nix/store/6shm8j674fk7290pb838wy9df9r42ydh-openvdb-5.0.0
checking for references to /tmp/nix-build-openvdb-5.0.0.drv-0 in /nix/store/6shm8j674fk7290pb838wy9df9r42ydh-openvdb-5.0.0...
/nix/store/6shm8j674fk7290pb838wy9df9r42ydh-openvdb-5.0.0
```
