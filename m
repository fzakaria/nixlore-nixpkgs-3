From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.8.0 -> 2.8.1
Date: Sun, 08 Apr 2018 13:43:06 +0000
Message-ID: <38348.c379551658@nixpkgs.nixlore.dev>
In-Reply-To: <38348@nixpkgs.nixlore.dev>
References: <38348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38348#issuecomment-379551658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38348&attempt_id=336b4f6c-7545-4bee-b478-4fe87616fb97)

Attempted: nodejs

Partial log (click to expand)
```
/nix/store/af3dnv7v1dh2ypcvq6i4l3wkafyy83ww-nodejs-6.14.1/lib/node_modules/npm/scripts/index-build.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/af3dnv7v1dh2ypcvq6i4l3wkafyy83ww-nodejs-6.14.1/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/af3dnv7v1dh2ypcvq6i4l3wkafyy83ww-nodejs-6.14.1
shrinking /nix/store/af3dnv7v1dh2ypcvq6i4l3wkafyy83ww-nodejs-6.14.1/bin/node
gzipping man pages under /nix/store/af3dnv7v1dh2ypcvq6i4l3wkafyy83ww-nodejs-6.14.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/af3dnv7v1dh2ypcvq6i4l3wkafyy83ww-nodejs-6.14.1/lib  /nix/store/af3dnv7v1dh2ypcvq6i4l3wkafyy83ww-nodejs-6.14.1/bin 
patching script interpreter paths in /nix/store/af3dnv7v1dh2ypcvq6i4l3wkafyy83ww-nodejs-6.14.1
checking for references to /tmp/nix-build-
nodejs-6.14.1.drv-0 in /nix/store/af3dnv7v1dh2ypcvq6i4l3wkafyy83ww-nodejs-6.14.1...
```
