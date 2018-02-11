From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 6.12.2 -> 6.12.3 (maintenance)
Date: Sun, 11 Feb 2018 22:20:10 +0000
Message-ID: <34860.c364794909@nixpkgs.nixlore.dev>
In-Reply-To: <34860@nixpkgs.nixlore.dev>
References: <34860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34860#issuecomment-364794909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34860&attempt_id=6ddb25af-8ffe-4feb-ae9a-8401e1f82f42)

Partial log (click to expand)
```
/nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3/lib/node_modules/npm/node_modules/nopt/examples/my-program.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3/bin/node"
/nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3/lib/node_modules/npm/scripts/index-build.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3/bin/node"
/nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3/lib/node_modules/npm/scripts/maketest: interpreter directive changed from "/usr/bin/env node" to "/nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3/bin/node"
/nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3/lib/node_modules/npm/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3/bin/node"
post-installation fixup
gzipping man pages under /nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3/lib  /nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3/bin
patching script interpreter paths in /nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3
/nix/store/iy53yi46wgxhn6s5wi0n22bac7d9ncsv-nodejs-6.12.3
```
