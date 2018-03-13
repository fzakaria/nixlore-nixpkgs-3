From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add headers output
Date: Tue, 13 Mar 2018 16:32:06 +0000
Message-ID: <36910.c372730074@nixpkgs.nixlore.dev>
In-Reply-To: <36910@nixpkgs.nixlore.dev>
References: <36910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36910#issuecomment-372730074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36910&attempt_id=50ebf047-5361-4b0b-8cb8-0c5ca08a62ee)

Attempted: nodejs

Partial log (click to expand)
```
/nix/store/h8jp0q7yvs5gpihz05mik0305636flh1-nodejs-6.13.0/lib/node_modules/npm/scripts/index-build.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/h8jp0q7yvs5gpihz05mik0305636flh1-nodejs-6.13.0/bin/node"
/nix/store/h8jp0q7yvs5gpihz05mik0305636flh1-nodejs-6.13.0/lib/node_modules/npm/scripts/maketest: interpreter directive changed from "/usr/bin/env node" to "/nix/store/h8jp0q7yvs5gpihz05mik0305636flh1-nodejs-6.13.0/bin/node"
post-installation fixup
gzipping man pages under /nix/store/h8jp0q7yvs5gpihz05mik0305636flh1-nodejs-6.13.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h8jp0q7yvs5gpihz05mik0305636flh1-nodejs-6.13.0/lib  /nix/store/h8jp0q7yvs5gpihz05mik0305636flh1-nodejs-6.13.0/bin
patching script interpreter paths in /nix/store/h8jp0q7yvs5gpihz05mik0305636flh1-nodejs-6.13.0
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/qqc8g2kfvh1j0hkwmjkqsmvsxrgsq2xg-nodejs-6.13.0-headers
/nix/store/h8jp0q7yvs5gpihz05mik0305636flh1-nodejs-6.13.0
```
