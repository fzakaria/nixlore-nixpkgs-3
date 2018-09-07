From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htslib: 1.7 -> 1.9
Date: Fri, 07 Sep 2018 03:27:42 +0000
Message-ID: <46270.c419311077@nixpkgs.nixlore.dev>
In-Reply-To: <46270@nixpkgs.nixlore.dev>
References: <46270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46270#issuecomment-419311077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46270&attempt_id=739b5ed5-e4ed-4060-9a14-5e1a3fd20938)

Attempted: htslib

Partial log (click to expand)
```
install -p -m 644 htslib/*.h /nix/store/hakym2r1shp1hlgj6cav2x2gqv3fmfnj-htslib-1.9/include/htslib
install -p -m 644 libhts.a /nix/store/hakym2r1shp1hlgj6cav2x2gqv3fmfnj-htslib-1.9/lib/libhts.a
install -p -m 644 bgzip.1 htsfile.1 tabix.1 /nix/store/hakym2r1shp1hlgj6cav2x2gqv3fmfnj-htslib-1.9/share/man/man1
install -p -m 644 faidx.5 sam.5 vcf.5 /nix/store/hakym2r1shp1hlgj6cav2x2gqv3fmfnj-htslib-1.9/share/man/man5
post-installation fixup
gzipping man pages under /nix/store/hakym2r1shp1hlgj6cav2x2gqv3fmfnj-htslib-1.9/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hakym2r1shp1hlgj6cav2x2gqv3fmfnj-htslib-1.9/lib  /nix/store/hakym2r1shp1hlgj6cav2x2gqv3fmfnj-htslib-1.9/bin
patching script interpreter paths in /nix/store/hakym2r1shp1hlgj6cav2x2gqv3fmfnj-htslib-1.9
/nix/store/hakym2r1shp1hlgj6cav2x2gqv3fmfnj-htslib-1.9
```
