From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albert: 0.14.15 -> 0.14.21
Date: Tue, 26 Jun 2018 19:33:46 +0000
Message-ID: <42626.c400435709@nixpkgs.nixlore.dev>
In-Reply-To: <42626@nixpkgs.nixlore.dev>
References: <42626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42626#issuecomment-400435709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42626&attempt_id=fc1ff3d5-5fa8-4963-a261-43068b085812)

Attempted: albert

Partial log (click to expand)
```
shrinking /nix/store/vnlvhppbqdsapz83jzvkl78pxvh57ciy-albert-0.14.21/libs/albert/libalbertcore.so
shrinking /nix/store/vnlvhppbqdsapz83jzvkl78pxvh57ciy-albert-0.14.21/libs/albert/libglobalshortcut.so
shrinking /nix/store/vnlvhppbqdsapz83jzvkl78pxvh57ciy-albert-0.14.21/libs/albert/libxdg.so
shrinking /nix/store/vnlvhppbqdsapz83jzvkl78pxvh57ciy-albert-0.14.21/bin/.albert-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vnlvhppbqdsapz83jzvkl78pxvh57ciy-albert-0.14.21/bin
patching script interpreter paths in /nix/store/vnlvhppbqdsapz83jzvkl78pxvh57ciy-albert-0.14.21
checking for references to /build in /nix/store/vnlvhppbqdsapz83jzvkl78pxvh57ciy-albert-0.14.21...
postPatchMkspecs
postPatchMkspecs
```
