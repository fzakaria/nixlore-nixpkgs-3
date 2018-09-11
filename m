From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: 6.14.3 -> 6.14.4
Date: Tue, 11 Sep 2018 13:55:24 +0000
Message-ID: <46507.c420283101@nixpkgs.nixlore.dev>
In-Reply-To: <46507@nixpkgs.nixlore.dev>
References: <46507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46507#issuecomment-420283101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46507&attempt_id=0df81902-3891-48cf-bf10-288deb6b5067)

Attempted: nodejs-6_x

Partial log (click to expand)
```
/nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/lib/node_modules/npm/scripts/index-build.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/bin/node"
/nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/lib/node_modules/npm/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4
shrinking /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/bin/node
gzipping man pages under /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/lib  /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/bin
patching script interpreter paths in /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4
checking for references to /build in /nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4...
```
