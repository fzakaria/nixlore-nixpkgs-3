From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: 6.14.3 -> 6.14.4
Date: Tue, 11 Sep 2018 04:01:07 +0000
Message-ID: <46507.c420139119@nixpkgs.nixlore.dev>
In-Reply-To: <46507@nixpkgs.nixlore.dev>
References: <46507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46507#issuecomment-420139119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46507&attempt_id=30b14510-5001-4ae0-acb3-675d3af92667)

Attempted: nodejs-10_x, nodejs-6_x

Partial log (click to expand)
```
/nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/lib/node_modules/npm/scripts/index-build.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4
shrinking /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/bin/node
gzipping man pages under /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/lib  /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/bin
patching script interpreter paths in /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4
checking for references to /build in /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4...
error: build of '/nix/store/82g11nw26k281j9ic734897xk11q0pn9-nodejs-10.10.0.drv' failed
```
