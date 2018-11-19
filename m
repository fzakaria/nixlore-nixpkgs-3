From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: 2.2.1 -> 2.2.2
Date: Mon, 19 Nov 2018 19:17:37 +0000
Message-ID: <50761.c440009688@nixpkgs.nixlore.dev>
In-Reply-To: <50761@nixpkgs.nixlore.dev>
References: <50761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50761#issuecomment-440009688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50761&attempt_id=d59eea55-1da1-4d40-bc81-b1fc67613ca4)

Attempted: gflags

Partial log (click to expand)
```
-- Installing: /nix/store/x76871ss9b3n5k5rk3il04bs031rkd2p-google-gflags-2.2.2/lib/cmake/gflags/gflags-nonamespace-targets.cmake
-- Installing: /nix/store/x76871ss9b3n5k5rk3il04bs031rkd2p-google-gflags-2.2.2/lib/cmake/gflags/gflags-nonamespace-targets-release.cmake
-- Installing: /nix/store/x76871ss9b3n5k5rk3il04bs031rkd2p-google-gflags-2.2.2/bin/gflags_completions.sh
-- Installing: /nix/store/x76871ss9b3n5k5rk3il04bs031rkd2p-google-gflags-2.2.2/lib/pkgconfig/gflags.pc
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x76871ss9b3n5k5rk3il04bs031rkd2p-google-gflags-2.2.2/lib  /nix/store/x76871ss9b3n5k5rk3il04bs031rkd2p-google-gflags-2.2.2/bin
patching script interpreter paths in /nix/store/x76871ss9b3n5k5rk3il04bs031rkd2p-google-gflags-2.2.2
/nix/store/x76871ss9b3n5k5rk3il04bs031rkd2p-google-gflags-2.2.2/bin/gflags_completions.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/x76871ss9b3n5k5rk3il04bs031rkd2p-google-gflags-2.2.2
```
