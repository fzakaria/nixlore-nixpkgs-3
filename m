From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lynis: 2.6.9 -> 2.7.0
Date: Sat, 10 Nov 2018 13:35:08 +0000
Message-ID: <50045.c437584219@nixpkgs.nixlore.dev>
In-Reply-To: <50045@nixpkgs.nixlore.dev>
References: <50045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50045#issuecomment-437584219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50045&attempt_id=d36bfb65-c8ad-4161-9137-796ded08e1de)

Attempted: lynis

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mh14kwzg3b423cfjcwl80lyxhmjnbf68-lynis-2.7.0/bin
patching script interpreter paths in /nix/store/mh14kwzg3b423cfjcwl80lyxhmjnbf68-lynis-2.7.0
/nix/store/mh14kwzg3b423cfjcwl80lyxhmjnbf68-lynis-2.7.0/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/mh14kwzg3b423cfjcwl80lyxhmjnbf68-lynis-2.7.0
```
