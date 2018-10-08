From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codimd: update patch and fix test
Date: Mon, 08 Oct 2018 20:55:15 +0000
Message-ID: <48075.c427976115@nixpkgs.nixlore.dev>
In-Reply-To: <48075@nixpkgs.nixlore.dev>
References: <48075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48075#issuecomment-427976115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48075&attempt_id=69a7411a-3ff3-491c-ac3c-c5037da80351)

Attempted: codimd

Partial log (click to expand)
```
            + 2 hidden modules
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xn7698q4l4cinmacwwv8ggm0yr161ppm-codimd-1.2.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xn7698q4l4cinmacwwv8ggm0yr161ppm-codimd-1.2.0/lib  /nix/store/xn7698q4l4cinmacwwv8ggm0yr161ppm-codimd-1.2.0/bin
patching script interpreter paths in /nix/store/xn7698q4l4cinmacwwv8ggm0yr161ppm-codimd-1.2.0
/nix/store/xn7698q4l4cinmacwwv8ggm0yr161ppm-codimd-1.2.0/bin/manage_users: interpreter directive changed from "/usr/bin/env node" to "/nix/store/kir61dr3zpfd7qig3qf4hy2chgb5ilyq-nodejs-6.14.4/bin/node"
checking for references to /build in /nix/store/xn7698q4l4cinmacwwv8ggm0yr161ppm-codimd-1.2.0...
/nix/store/xn7698q4l4cinmacwwv8ggm0yr161ppm-codimd-1.2.0
```
