From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.7.1 -> 0.8.0
Date: Sun, 04 Mar 2018 04:06:53 +0000
Message-ID: <36264.c370200447@nixpkgs.nixlore.dev>
In-Reply-To: <36264@nixpkgs.nixlore.dev>
References: <36264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36264#issuecomment-370200447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36264&attempt_id=63332805-a61f-4760-81c2-18145a477b91)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0
shrinking /nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/bin/.kitty-wrapped
shrinking /nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/lib/kitty/kittens/unicode_input/unicode_names.so
shrinking /nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/lib/kitty/kitty/fast_data_types.so
shrinking /nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/lib/kitty/kitty/glfw-x11.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/lib  /nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/bin 
patching script interpreter paths in /nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0
checking for references to /tmp/nix-build-kitty-0.8.0.drv-0 in /nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0...
/nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0
```
