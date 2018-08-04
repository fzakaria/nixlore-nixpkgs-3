From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.9.2 -> 1.9.4
Date: Sat, 04 Aug 2018 22:21:53 +0000
Message-ID: <44477.c410481507@nixpkgs.nixlore.dev>
In-Reply-To: <44477@nixpkgs.nixlore.dev>
References: <44477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44477#issuecomment-410481507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44477&attempt_id=8da319bc-d285-4817-8c4e-69e36fc48584)

Attempted: yarn, yarn2nix

Partial log (click to expand)
```
Linked yarn2nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ipsz338170ims9cybydlpjh8x60kl2x-yarn2nix-1.0.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ipsz338170ims9cybydlpjh8x60kl2x-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/5ipsz338170ims9cybydlpjh8x60kl2x-yarn2nix-1.0.0
/nix/store/5ipsz338170ims9cybydlpjh8x60kl2x-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/cfb5x2nxr6jvfhnbaq8xlz6s89lmnyv8-nodejs-8.11.3/bin/node"
checking for references to /build in /nix/store/5ipsz338170ims9cybydlpjh8x60kl2x-yarn2nix-1.0.0...
/nix/store/iyjizpgkz3basp7rrs8w974w2ph10w59-yarn-1.9.4
/nix/store/5ipsz338170ims9cybydlpjh8x60kl2x-yarn2nix-1.0.0
```
