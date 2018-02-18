From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 6.12.3 -> 6.13.0
Date: Sun, 18 Feb 2018 15:37:13 +0000
Message-ID: <35118.c366524511@nixpkgs.nixlore.dev>
In-Reply-To: <35118@nixpkgs.nixlore.dev>
References: <35118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35118#issuecomment-366524511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35118&attempt_id=9388f7e1-c034-41c4-bbd9-7dcea652dc06)

Partial log (click to expand)
```
/nix/store/k8yvf022p9hspp5lkrknjpnxpqda4mk5-nodejs-6.13.0/lib/node_modules/npm/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/k8yvf022p9hspp5lkrknjpnxpqda4mk5-nodejs-6.13.0/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k8yvf022p9hspp5lkrknjpnxpqda4mk5-nodejs-6.13.0
shrinking /nix/store/k8yvf022p9hspp5lkrknjpnxpqda4mk5-nodejs-6.13.0/bin/node
gzipping man pages under /nix/store/k8yvf022p9hspp5lkrknjpnxpqda4mk5-nodejs-6.13.0/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k8yvf022p9hspp5lkrknjpnxpqda4mk5-nodejs-6.13.0/lib  /nix/store/k8yvf022p9hspp5lkrknjpnxpqda4mk5-nodejs-6.13.0/bin
patching script interpreter paths in /nix/store/k8yvf022p9hspp5lkrknjpnxpqda4mk5-nodejs-6.13.0
checking for references to /build in /nix/store/k8yvf022p9hspp5lkrknjpnxpqda4mk5-nodejs-6.13.0...
/nix/store/k8yvf022p9hspp5lkrknjpnxpqda4mk5-nodejs-6.13.0
```
