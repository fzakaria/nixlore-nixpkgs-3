From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.4 -> 7.6.6
Date: Wed, 19 Sep 2018 21:44:05 +0000
Message-ID: <46253.c422968910@nixpkgs.nixlore.dev>
In-Reply-To: <46253@nixpkgs.nixlore.dev>
References: <46253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46253#issuecomment-422968910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46253&attempt_id=5a9ed578-36e5-4e95-85a9-2c56be10f9eb)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6iam50akjm2vgqddcxwvgib9a3yi0gls-boehm-gc-7.6.6-dev
patching script interpreter paths in /nix/store/6iam50akjm2vgqddcxwvgib9a3yi0gls-boehm-gc-7.6.6-dev
checking for references to /build in /nix/store/6iam50akjm2vgqddcxwvgib9a3yi0gls-boehm-gc-7.6.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/x67962h9c4h42s61bwcfnwq6n3ldyv3q-boehm-gc-7.6.6-doc
patching script interpreter paths in /nix/store/x67962h9c4h42s61bwcfnwq6n3ldyv3q-boehm-gc-7.6.6-doc
checking for references to /build in /nix/store/x67962h9c4h42s61bwcfnwq6n3ldyv3q-boehm-gc-7.6.6-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/mlx69igy0qjnj5n8369di3015fv0g4cr-boehm-gc-7.6.6-debug
patching script interpreter paths in /nix/store/mlx69igy0qjnj5n8369di3015fv0g4cr-boehm-gc-7.6.6-debug
checking for references to /build in /nix/store/mlx69igy0qjnj5n8369di3015fv0g4cr-boehm-gc-7.6.6-debug...
/nix/store/k2a3disxn48w372a9iszrfcp3cz709z2-boehm-gc-7.6.6
```
