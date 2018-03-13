From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add headers output
Date: Tue, 13 Mar 2018 18:07:43 +0000
Message-ID: <36910.c372763682@nixpkgs.nixlore.dev>
In-Reply-To: <36910@nixpkgs.nixlore.dev>
References: <36910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36910#issuecomment-372763682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36910&attempt_id=ccf55ee3-84eb-4ea6-ab13-daf702bd0780)

Attempted: nodejs

Partial log (click to expand)
```
/nix/store/pc2jcs6a934jlzhi0j0mf114h1n0xzy8-nodejs-6.13.0/lib/node_modules/npm/scripts/maketest: interpreter directive changed from "/usr/bin/env node" to "/nix/store/pc2jcs6a934jlzhi0j0mf114h1n0xzy8-nodejs-6.13.0/bin/node"
/nix/store/pc2jcs6a934jlzhi0j0mf114h1n0xzy8-nodejs-6.13.0/lib/node_modules/npm/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/pc2jcs6a934jlzhi0j0mf114h1n0xzy8-nodejs-6.13.0/bin/node"
post-installation fixup
gzipping man pages under /nix/store/pc2jcs6a934jlzhi0j0mf114h1n0xzy8-nodejs-6.13.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pc2jcs6a934jlzhi0j0mf114h1n0xzy8-nodejs-6.13.0/lib  /nix/store/pc2jcs6a934jlzhi0j0mf114h1n0xzy8-nodejs-6.13.0/bin
patching script interpreter paths in /nix/store/pc2jcs6a934jlzhi0j0mf114h1n0xzy8-nodejs-6.13.0
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/llrys77apnw13191nic4h557w6g2wvrc-nodejs-6.13.0-headers
/nix/store/pc2jcs6a934jlzhi0j0mf114h1n0xzy8-nodejs-6.13.0
```
