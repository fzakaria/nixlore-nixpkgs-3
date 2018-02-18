From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 6.12.3 -> 6.13.0
Date: Sun, 18 Feb 2018 15:21:13 +0000
Message-ID: <35118.c366523383@nixpkgs.nixlore.dev>
In-Reply-To: <35118@nixpkgs.nixlore.dev>
References: <35118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35118#issuecomment-366523383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35118&attempt_id=ef790769-0ec0-4667-8a7a-46c3fdf32655)

Partial log (click to expand)
```
/nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0/lib/node_modules/npm/node_modules/semver/bin/semver: interpreter directive changed from "/usr/bin/env node" to "/nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0/bin/node"
/nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0/lib/node_modules/npm/node_modules/which/bin/which: interpreter directive changed from "/usr/bin/env node" to "/nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0/bin/node"
/nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0/lib/node_modules/npm/scripts/index-build.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0/bin/node"
/nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0/lib/node_modules/npm/scripts/maketest: interpreter directive changed from "/usr/bin/env node" to "/nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0/bin/node"
post-installation fixup
gzipping man pages under /nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0/lib  /nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0/bin
patching script interpreter paths in /nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0
/nix/store/8zmq8grv270rnzhindfzvq2qnsd95yd7-nodejs-6.13.0
```
