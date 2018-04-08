From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.8.0 -> 2.8.1
Date: Sun, 08 Apr 2018 14:14:40 +0000
Message-ID: <38348.c379553795@nixpkgs.nixlore.dev>
In-Reply-To: <38348@nixpkgs.nixlore.dev>
References: <38348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38348#issuecomment-379553795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38348&attempt_id=3c7518a9-d8b2-4551-822a-ea5923fdbcd8)

Attempted: nodejs

Partial log (click to expand)
```
/nix/store/x6lxi332mj4vfmwbbzr6yn1w18lns7vj-nodejs-6.14.1/lib/node_modules/npm/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/x6lxi332mj4vfmwbbzr6yn1w18lns7vj-nodejs-6.14.1/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x6lxi332mj4vfmwbbzr6yn1w18lns7vj-nodejs-6.14.1
shrinking /nix/store/x6lxi332mj4vfmwbbzr6yn1w18lns7vj-nodejs-6.14.1/bin/node
gzipping man pages under /nix/store/x6lxi332mj4vfmwbbzr6yn1w18lns7vj-nodejs-6.14.1/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x6lxi332mj4vfmwbbzr6yn1w18lns7vj-nodejs-6.14.1/lib  /nix/store/x6lxi332mj4vfmwbbzr6yn1w18lns7vj-nodejs-6.14.1/bin
patching script interpreter paths in /nix/store/x6lxi332mj4vfmwbbzr6yn1w18lns7vj-nodejs-6.14.1
checking for references to /build in /nix/store/x6lxi332mj4vfmwbbzr6yn1w18lns7vj-nodejs-6.14.1...
/nix/store/x6lxi332mj4vfmwbbzr6yn1w18lns7vj-nodejs-6.14.1
```
