From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumstick: 1.1.0 -> 1.1.1
Date: Thu, 08 Mar 2018 15:12:20 +0000
Message-ID: <36511.c371516121@nixpkgs.nixlore.dev>
In-Reply-To: <36511@nixpkgs.nixlore.dev>
References: <36511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36511#issuecomment-371516121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36511&attempt_id=6d9c8322-2b4e-4d7d-b61c-9b4bd6abe12a)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/hj8ay7bmxbb475c8pa0gq6dzlzdazmm1-drumstick-1.1.1-dev
checking for references to /tmp/nix-build-drumstick-1.1.1.drv-0 in /nix/store/hj8ay7bmxbb475c8pa0gq6dzlzdazmm1-drumstick-1.1.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/5nia1c9nf3yyrjlpc967v7z47rj4zq99-drumstick-1.1.1-man
gzipping man pages under /nix/store/5nia1c9nf3yyrjlpc967v7z47rj4zq99-drumstick-1.1.1-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
/nix/store/38x7gw88p7nwk586p5s5synjz2x1nral-drumstick-1.1.1
patching script interpreter paths in /nix/store/5nia1c9nf3yyrjlpc967v7z47rj4zq99-drumstick-1.1.1-man
checking for references to /tmp/nix-build-drumstick-1.1.1.drv-0 in /nix/store/5nia1c9nf3yyrjlpc967v7z47rj4zq99-drumstick-1.1.1-man...
postPatchMkspecs
```
