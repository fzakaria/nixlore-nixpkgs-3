From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yarn2nix: Init at 0.1.0
Date: Mon, 05 Mar 2018 18:17:47 +0000
Message-ID: <35340.c370512602@nixpkgs.nixlore.dev>
In-Reply-To: <35340@nixpkgs.nixlore.dev>
References: <35340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35340#issuecomment-370512602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35340&attempt_id=99bf07ad-bc57-4d33-94ad-6f7f691754d4)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
Processing  yarn2nix
Linked yarn2nix
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9d2la1l6iqmm72rhwz28xglgrjz9vznq-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/9d2la1l6iqmm72rhwz28xglgrjz9vznq-yarn2nix-1.0.0
/nix/store/9d2la1l6iqmm72rhwz28xglgrjz9vznq-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/bin/node"
/nix/store/9d2la1l6iqmm72rhwz28xglgrjz9vznq-yarn2nix-1.0.0
```
