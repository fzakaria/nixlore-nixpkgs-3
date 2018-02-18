From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 6.12.3 -> 6.13.0
Date: Sun, 18 Feb 2018 15:41:45 +0000
Message-ID: <35118.c366524824@nixpkgs.nixlore.dev>
In-Reply-To: <35118@nixpkgs.nixlore.dev>
References: <35118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35118#issuecomment-366524824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35118&attempt_id=7336301c-2384-4d92-9b8e-9cb89c1c7677)

Partial log (click to expand)
```
/nix/store/wl0ljm3kb3wcxvxxmr6fab8nwycvn7cr-nodejs-6.13.0/lib/node_modules/npm/scripts/index-build.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/wl0ljm3kb3wcxvxxmr6fab8nwycvn7cr-nodejs-6.13.0/bin/node"
/nix/store/wl0ljm3kb3wcxvxxmr6fab8nwycvn7cr-nodejs-6.13.0/lib/node_modules/npm/scripts/maketest: interpreter directive changed from "/usr/bin/env node" to "/nix/store/wl0ljm3kb3wcxvxxmr6fab8nwycvn7cr-nodejs-6.13.0/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wl0ljm3kb3wcxvxxmr6fab8nwycvn7cr-nodejs-6.13.0
shrinking /nix/store/wl0ljm3kb3wcxvxxmr6fab8nwycvn7cr-nodejs-6.13.0/bin/node
gzipping man pages under /nix/store/wl0ljm3kb3wcxvxxmr6fab8nwycvn7cr-nodejs-6.13.0/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wl0ljm3kb3wcxvxxmr6fab8nwycvn7cr-nodejs-6.13.0/lib  /nix/store/wl0ljm3kb3wcxvxxmr6fab8nwycvn7cr-nodejs-6.13.0/bin
patching script interpreter paths in /nix/store/wl0ljm3kb3wcxvxxmr6fab8nwycvn7cr-nodejs-6.13.0
checking for references to /build in /nix/store/wl0ljm3kb3wcxvxxmr6fab8nwycvn7cr-nodejs-6.13.0...
```
