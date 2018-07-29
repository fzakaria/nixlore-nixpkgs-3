From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpk: adopt error recovery patch
Date: Sun, 29 Jul 2018 16:44:20 +0000
Message-ID: <44201.c408689982@nixpkgs.nixlore.dev>
In-Reply-To: <44201@nixpkgs.nixlore.dev>
References: <44201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44201#issuecomment-408689982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44201&attempt_id=9bea5b22-2f24-4d3d-8049-fd6319367190)

Attempted: glpk

Partial log (click to expand)
```
make[2]: Leaving directory '/build/glpk-4.65'
make[1]: Leaving directory '/build/glpk-4.65'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fclcqvbqjpqw0klw7mbpz6hymknv1lph-glpk-4.65
shrinking /nix/store/fclcqvbqjpqw0klw7mbpz6hymknv1lph-glpk-4.65/bin/glpsol
shrinking /nix/store/fclcqvbqjpqw0klw7mbpz6hymknv1lph-glpk-4.65/lib/libglpk.so.40.3.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fclcqvbqjpqw0klw7mbpz6hymknv1lph-glpk-4.65/lib  /nix/store/fclcqvbqjpqw0klw7mbpz6hymknv1lph-glpk-4.65/bin
patching script interpreter paths in /nix/store/fclcqvbqjpqw0klw7mbpz6hymknv1lph-glpk-4.65
checking for references to /build in /nix/store/fclcqvbqjpqw0klw7mbpz6hymknv1lph-glpk-4.65...
```
