From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 6.12.2 -> 6.12.3 (maintenance)
Date: Sun, 11 Feb 2018 22:01:42 +0000
Message-ID: <34860.c364793361@nixpkgs.nixlore.dev>
In-Reply-To: <34860@nixpkgs.nixlore.dev>
References: <34860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34860#issuecomment-364793361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34860&attempt_id=bec6551e-02ca-4748-9a22-3be93b44ec6c)

Partial log (click to expand)
```
/nix/store/w84lrd72wasdnvyv4cxgax0zk2a4zhl0-nodejs-6.12.3/lib/node_modules/npm/scripts/index-build.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/w84lrd72wasdnvyv4cxgax0zk2a4zhl0-nodejs-6.12.3/bin/node"
/nix/store/w84lrd72wasdnvyv4cxgax0zk2a4zhl0-nodejs-6.12.3/lib/node_modules/npm/scripts/maketest: interpreter directive changed from "/usr/bin/env node" to "/nix/store/w84lrd72wasdnvyv4cxgax0zk2a4zhl0-nodejs-6.12.3/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w84lrd72wasdnvyv4cxgax0zk2a4zhl0-nodejs-6.12.3
shrinking /nix/store/w84lrd72wasdnvyv4cxgax0zk2a4zhl0-nodejs-6.12.3/bin/node
gzipping man pages under /nix/store/w84lrd72wasdnvyv4cxgax0zk2a4zhl0-nodejs-6.12.3/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w84lrd72wasdnvyv4cxgax0zk2a4zhl0-nodejs-6.12.3/lib  /nix/store/w84lrd72wasdnvyv4cxgax0zk2a4zhl0-nodejs-6.12.3/bin
patching script interpreter paths in /nix/store/w84lrd72wasdnvyv4cxgax0zk2a4zhl0-nodejs-6.12.3
checking for references to /build in /nix/store/w84lrd72wasdnvyv4cxgax0zk2a4zhl0-nodejs-6.12.3...
```
