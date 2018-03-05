From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yarn2nix: Init at 0.1.0
Date: Mon, 05 Mar 2018 18:42:31 +0000
Message-ID: <35340.c370520154@nixpkgs.nixlore.dev>
In-Reply-To: <35340@nixpkgs.nixlore.dev>
References: <35340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35340#issuecomment-370520154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35340&attempt_id=17949b64-51bf-4e9f-ae36-83459501d9b7)

Partial log (click to expand)
```
Processing  yarn2nix
Linked yarn2nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wgmhjrjyk9xqfkd8sh54iv5cjbsl361s-yarn2nix-1.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wgmhjrjyk9xqfkd8sh54iv5cjbsl361s-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/wgmhjrjyk9xqfkd8sh54iv5cjbsl361s-yarn2nix-1.0.0
/nix/store/wgmhjrjyk9xqfkd8sh54iv5cjbsl361s-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/5sxwzjy7mh9ilwgmkzbh0dp3xhkvgrqk-nodejs-6.13.0/bin/node"
checking for references to /build in /nix/store/wgmhjrjyk9xqfkd8sh54iv5cjbsl361s-yarn2nix-1.0.0...
/nix/store/wgmhjrjyk9xqfkd8sh54iv5cjbsl361s-yarn2nix-1.0.0
```
