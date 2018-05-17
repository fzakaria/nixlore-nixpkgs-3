From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria: 1.33.1 -> 1.34.0
Date: Thu, 17 May 2018 20:04:30 +0000
Message-ID: <40698.c389992186@nixpkgs.nixlore.dev>
In-Reply-To: <40698@nixpkgs.nixlore.dev>
References: <40698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40698#issuecomment-389992186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40698&attempt_id=a8510a06-887e-4a5a-ad54-7bf21579c59d)

Attempted: aria

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0rm0pkivxchx1q2j04svpbqmwpkdr6l9-aria2-1.34.0
shrinking /nix/store/0rm0pkivxchx1q2j04svpbqmwpkdr6l9-aria2-1.34.0/bin/aria2c
gzipping man pages under /nix/store/0rm0pkivxchx1q2j04svpbqmwpkdr6l9-aria2-1.34.0/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0rm0pkivxchx1q2j04svpbqmwpkdr6l9-aria2-1.34.0/bin
patching script interpreter paths in /nix/store/0rm0pkivxchx1q2j04svpbqmwpkdr6l9-aria2-1.34.0
checking for references to /build in /nix/store/0rm0pkivxchx1q2j04svpbqmwpkdr6l9-aria2-1.34.0...
/nix/store/0rm0pkivxchx1q2j04svpbqmwpkdr6l9-aria2-1.34.0
```
