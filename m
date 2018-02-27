From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: ship with development headers
Date: Tue, 27 Feb 2018 01:04:09 +0000
Message-ID: <35568.c368709044@nixpkgs.nixlore.dev>
In-Reply-To: <35568@nixpkgs.nixlore.dev>
References: <35568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35568#issuecomment-368709044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35568&attempt_id=382de2e5-7279-4367-8e52-c922c6a54664)

Partial log (click to expand)
```
/nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0/lib/node_modules/npm/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0
shrinking /nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0/bin/node
gzipping man pages under /nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0/lib  /nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0/bin
patching script interpreter paths in /nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0
checking for references to /build in /nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0...
/nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0
```
