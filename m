From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bunny: init at 1.1
Date: Tue, 28 Aug 2018 21:15:27 +0000
Message-ID: <45714.c416743138@nixpkgs.nixlore.dev>
In-Reply-To: <45714@nixpkgs.nixlore.dev>
References: <45714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45714#issuecomment-416743138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45714&attempt_id=c73f9d24-ceff-4eb3-b710-7c9ab2adfcdf)

Attempted: bunny

Partial log (click to expand)
```
        "//nix/store/fpm3llv39rx9mmzlwkvknizk869vb3g8-bunny-1.1/bin/bunny"
mkdir -p "//nix/store/fpm3llv39rx9mmzlwkvknizk869vb3g8-bunny-1.1/share/bunny"
cp -r src/backend \
        "//nix/store/fpm3llv39rx9mmzlwkvknizk869vb3g8-bunny-1.1/share/bunny/"
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fpm3llv39rx9mmzlwkvknizk869vb3g8-bunny-1.1/bin
patching script interpreter paths in /nix/store/fpm3llv39rx9mmzlwkvknizk869vb3g8-bunny-1.1
/nix/store/fpm3llv39rx9mmzlwkvknizk869vb3g8-bunny-1.1/bin/bunny: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/fpm3llv39rx9mmzlwkvknizk869vb3g8-bunny-1.1
```
