From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kail: init at 0.6.0
Date: Wed, 11 Jul 2018 10:11:34 +0000
Message-ID: <43278.c404117654@nixpkgs.nixlore.dev>
In-Reply-To: <43278@nixpkgs.nixlore.dev>
References: <43278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43278#issuecomment-404117654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43278&attempt_id=3be5e238-5d04-4a90-af86-d2c166a97dab)

Attempted: kail

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7rxp0qb5zlnqv0dyz7aqjifdjllr2d50-kail-0.6.0-bin/bin 
patching script interpreter paths in /nix/store/7rxp0qb5zlnqv0dyz7aqjifdjllr2d50-kail-0.6.0-bin
checking for references to /tmp/nix-build-kail-0.6.0.drv-0 in /nix/store/7rxp0qb5zlnqv0dyz7aqjifdjllr2d50-kail-0.6.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/pljwwff3i69wz113bvdk3vqg2zacj4v3-kail-0.6.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pljwwff3i69wz113bvdk3vqg2zacj4v3-kail-0.6.0
/nix/store/pljwwff3i69wz113bvdk3vqg2zacj4v3-kail-0.6.0/share/go/src/github.com/boz/kail/release.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/pljwwff3i69wz113bvdk3vqg2zacj4v3-kail-0.6.0/share/go/src/github.com/boz/kail/_example/demo.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-kail-0.6.0.drv-0 in /nix/store/pljwwff3i69wz113bvdk3vqg2zacj4v3-kail-0.6.0...
/nix/store/7rxp0qb5zlnqv0dyz7aqjifdjllr2d50-kail-0.6.0-bin
```
