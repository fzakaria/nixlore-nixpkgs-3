From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: more fixes to tests
Date: Wed, 18 Jul 2018 13:05:03 +0000
Message-ID: <43700.c405923095@nixpkgs.nixlore.dev>
In-Reply-To: <43700@nixpkgs.nixlore.dev>
References: <43700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43700#issuecomment-405923095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43700&attempt_id=10d77408-2a6e-4004-ae60-afc75ea61058)

Attempted: at-spi2-atk, at-spi2-core, fribidi, libnice, librdf

Partial log (click to expand)
```
shrinking /nix/store/pcg6h1dnbqkm9acn7d52ai6hqx0vnyrc-liblrdf-0.5.0/lib/liblrdf.so.2.0.0
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pcg6h1dnbqkm9acn7d52ai6hqx0vnyrc-liblrdf-0.5.0/lib
patching script interpreter paths in /nix/store/pcg6h1dnbqkm9acn7d52ai6hqx0vnyrc-liblrdf-0.5.0
checking for references to /build in /nix/store/pcg6h1dnbqkm9acn7d52ai6hqx0vnyrc-liblrdf-0.5.0...
/nix/store/sw01ib2kcc5wfzlir4jjhb9b78b6cfq5-at-spi2-atk-2.26.2
/nix/store/0zzc3y9plkfnv2n3asvph0snkmi383i0-at-spi2-core-2.28.0
/nix/store/gwck3q705ckmhn2bzms0g22dmdi302qn-fribidi-1.0.4
/nix/store/mylyhlbd95j7j3021z9iha0sihpma3fq-libnice-0.1.14
/nix/store/pcg6h1dnbqkm9acn7d52ai6hqx0vnyrc-liblrdf-0.5.0
```
