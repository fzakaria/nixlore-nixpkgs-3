From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmspack: 0.6alpha -> 0.7.1alpha
Date: Wed, 15 Aug 2018 22:32:17 +0000
Message-ID: <45093.c413359814@nixpkgs.nixlore.dev>
In-Reply-To: <45093@nixpkgs.nixlore.dev>
References: <45093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45093#issuecomment-413359814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45093&attempt_id=7c5856b1-d609-4f24-a763-2dd70e1a1812)

Attempted: libmspack

Partial log (click to expand)
```
shrinking /nix/store/m8wimj2ya2aliq98cjwppjs51g39s08k-libmspack-0.7.1alpha/bin/chmextract
shrinking /nix/store/m8wimj2ya2aliq98cjwppjs51g39s08k-libmspack-0.7.1alpha/bin/msexpand
shrinking /nix/store/m8wimj2ya2aliq98cjwppjs51g39s08k-libmspack-0.7.1alpha/bin/cabrip
shrinking /nix/store/m8wimj2ya2aliq98cjwppjs51g39s08k-libmspack-0.7.1alpha/bin/oabextract
shrinking /nix/store/m8wimj2ya2aliq98cjwppjs51g39s08k-libmspack-0.7.1alpha/lib/libmspack.so.0.1.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m8wimj2ya2aliq98cjwppjs51g39s08k-libmspack-0.7.1alpha/lib  /nix/store/m8wimj2ya2aliq98cjwppjs51g39s08k-libmspack-0.7.1alpha/bin
patching script interpreter paths in /nix/store/m8wimj2ya2aliq98cjwppjs51g39s08k-libmspack-0.7.1alpha
checking for references to /build in /nix/store/m8wimj2ya2aliq98cjwppjs51g39s08k-libmspack-0.7.1alpha...
/nix/store/m8wimj2ya2aliq98cjwppjs51g39s08k-libmspack-0.7.1alpha
```
