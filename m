From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.7.1 -> 0.8.0
Date: Sun, 04 Mar 2018 04:02:17 +0000
Message-ID: <36264.c370200308@nixpkgs.nixlore.dev>
In-Reply-To: <36264@nixpkgs.nixlore.dev>
References: <36264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36264#issuecomment-370200308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36264&attempt_id=7d1976d5-8078-473d-9acd-3d8c15d20e26)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1wmdqk16wpab3bchbi61y9vajm0l4ql7-kitty-0.8.0
shrinking /nix/store/1wmdqk16wpab3bchbi61y9vajm0l4ql7-kitty-0.8.0/lib/kitty/kittens/unicode_input/unicode_names.so
shrinking /nix/store/1wmdqk16wpab3bchbi61y9vajm0l4ql7-kitty-0.8.0/lib/kitty/kitty/fast_data_types.so
shrinking /nix/store/1wmdqk16wpab3bchbi61y9vajm0l4ql7-kitty-0.8.0/lib/kitty/kitty/glfw-x11.so
shrinking /nix/store/1wmdqk16wpab3bchbi61y9vajm0l4ql7-kitty-0.8.0/bin/.kitty-wrapped
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1wmdqk16wpab3bchbi61y9vajm0l4ql7-kitty-0.8.0/lib  /nix/store/1wmdqk16wpab3bchbi61y9vajm0l4ql7-kitty-0.8.0/bin
patching script interpreter paths in /nix/store/1wmdqk16wpab3bchbi61y9vajm0l4ql7-kitty-0.8.0
checking for references to /build in /nix/store/1wmdqk16wpab3bchbi61y9vajm0l4ql7-kitty-0.8.0...
/nix/store/1wmdqk16wpab3bchbi61y9vajm0l4ql7-kitty-0.8.0
```
