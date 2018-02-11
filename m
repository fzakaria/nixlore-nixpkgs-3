From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 6.12.2 -> 6.12.3 (maintenance)
Date: Sun, 11 Feb 2018 22:03:05 +0000
Message-ID: <34860.c364793502@nixpkgs.nixlore.dev>
In-Reply-To: <34860@nixpkgs.nixlore.dev>
References: <34860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34860#issuecomment-364793502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34860&attempt_id=95ea4b65-4da6-486c-a6e9-24b8dcefc0d9)

Partial log (click to expand)
```
/nix/store/4x39fr8vww41wzpqnp0zq5rvca6z7pjp-nodejs-6.12.3/lib/node_modules/npm/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/4x39fr8vww41wzpqnp0zq5rvca6z7pjp-nodejs-6.12.3/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4x39fr8vww41wzpqnp0zq5rvca6z7pjp-nodejs-6.12.3
shrinking /nix/store/4x39fr8vww41wzpqnp0zq5rvca6z7pjp-nodejs-6.12.3/bin/node
gzipping man pages under /nix/store/4x39fr8vww41wzpqnp0zq5rvca6z7pjp-nodejs-6.12.3/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4x39fr8vww41wzpqnp0zq5rvca6z7pjp-nodejs-6.12.3/lib  /nix/store/4x39fr8vww41wzpqnp0zq5rvca6z7pjp-nodejs-6.12.3/bin
patching script interpreter paths in /nix/store/4x39fr8vww41wzpqnp0zq5rvca6z7pjp-nodejs-6.12.3
checking for references to /build in /nix/store/4x39fr8vww41wzpqnp0zq5rvca6z7pjp-nodejs-6.12.3...
/nix/store/4x39fr8vww41wzpqnp0zq5rvca6z7pjp-nodejs-6.12.3
```
