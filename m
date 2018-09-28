From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.9.4 -> 1.10.1
Date: Fri, 28 Sep 2018 18:28:38 +0000
Message-ID: <47405.c425526171@nixpkgs.nixlore.dev>
In-Reply-To: <47405@nixpkgs.nixlore.dev>
References: <47405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47405#issuecomment-425526171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47405&attempt_id=1237f83c-4bad-4604-acd6-f3aeed59b282)

Attempted: yarn2nix

Partial log (click to expand)
```
Processing  yarn2nix
Linked yarn2nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9swwdghsibvy0nd4qm3rxh242b3jynvb-yarn2nix-1.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9swwdghsibvy0nd4qm3rxh242b3jynvb-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/9swwdghsibvy0nd4qm3rxh242b3jynvb-yarn2nix-1.0.0
/nix/store/9swwdghsibvy0nd4qm3rxh242b3jynvb-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/iihxydrz8wd8d1hvgjkabkxlg9xwdxd9-nodejs-8.11.4/bin/node"
checking for references to /build in /nix/store/9swwdghsibvy0nd4qm3rxh242b3jynvb-yarn2nix-1.0.0...
/nix/store/9swwdghsibvy0nd4qm3rxh242b3jynvb-yarn2nix-1.0.0
```
