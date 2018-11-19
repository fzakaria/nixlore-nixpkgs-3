From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.3.0 -> 1.3.10
Date: Mon, 19 Nov 2018 13:40:50 +0000
Message-ID: <50722.c439895995@nixpkgs.nixlore.dev>
In-Reply-To: <50722@nixpkgs.nixlore.dev>
References: <50722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50722#issuecomment-439895995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50722&attempt_id=9e6cea38-0301-4f60-9f72-45557e7b3762)

Attempted: kotlin

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ipaz6wgvcp85m9ig1xm20kci9312rrin-kotlin-1.3.10/lib  /nix/store/ipaz6wgvcp85m9ig1xm20kci9312rrin-kotlin-1.3.10/bin
patching script interpreter paths in /nix/store/ipaz6wgvcp85m9ig1xm20kci9312rrin-kotlin-1.3.10
/nix/store/ipaz6wgvcp85m9ig1xm20kci9312rrin-kotlin-1.3.10/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ipaz6wgvcp85m9ig1xm20kci9312rrin-kotlin-1.3.10/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ipaz6wgvcp85m9ig1xm20kci9312rrin-kotlin-1.3.10/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ipaz6wgvcp85m9ig1xm20kci9312rrin-kotlin-1.3.10/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ipaz6wgvcp85m9ig1xm20kci9312rrin-kotlin-1.3.10/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/ipaz6wgvcp85m9ig1xm20kci9312rrin-kotlin-1.3.10
```
