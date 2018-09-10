From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunny: 1.2 -> 1.3
Date: Mon, 10 Sep 2018 20:52:57 +0000
Message-ID: <46498.c420057015@nixpkgs.nixlore.dev>
In-Reply-To: <46498@nixpkgs.nixlore.dev>
References: <46498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46498#issuecomment-420057015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46498&attempt_id=e2884583-132a-4375-942e-69bc3a2c6c09)

Attempted: bunny

Partial log (click to expand)
```
        "//nix/store/44j0kzbhbii06kx86g5cf4mp7rwh545r-bunny-1.3/bin/bunny"
mkdir -p "//nix/store/44j0kzbhbii06kx86g5cf4mp7rwh545r-bunny-1.3/share/bunny"
cp -r src/backend \
        "//nix/store/44j0kzbhbii06kx86g5cf4mp7rwh545r-bunny-1.3/share/bunny/"
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/44j0kzbhbii06kx86g5cf4mp7rwh545r-bunny-1.3/bin
patching script interpreter paths in /nix/store/44j0kzbhbii06kx86g5cf4mp7rwh545r-bunny-1.3
/nix/store/44j0kzbhbii06kx86g5cf4mp7rwh545r-bunny-1.3/bin/bunny: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/44j0kzbhbii06kx86g5cf4mp7rwh545r-bunny-1.3
```
