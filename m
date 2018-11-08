From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] atlas: remove
Date: Thu, 08 Nov 2018 21:36:33 +0000
Message-ID: <49776.c437164699@nixpkgs.nixlore.dev>
In-Reply-To: <49776@nixpkgs.nixlore.dev>
References: <49776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49776#issuecomment-437164699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49776&attempt_id=8cb65a8d-6b44-4c67-92a4-471e3d019004)

Attempted: liblapack, shogun

Partial log (click to expand)
```
shrinking /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/share/shogun/examples/libshogun/library_map
shrinking /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/share/shogun/examples/libshogun/library_mldatahdf5
shrinking /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/share/shogun/examples/libshogun/modelselection_apply_parameter_tree
shrinking /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/share/shogun/examples/libshogun/modelselection_grid_search_string_kernel
shrinking /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/share/shogun/examples/libshogun/evaluation_cross_validation_mkl_weight_storage
shrinking /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/share/shogun/examples/libshogun/classifier_multiclass_ecoc_discriminant
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0/lib
patching script interpreter paths in /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0
checking for references to /build in /nix/store/byylcimd0g2lvg51ks58fn2h11c5mvk4-shogun-6.0.0...
```
