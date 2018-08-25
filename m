From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Sat, 25 Aug 2018 12:04:25 +0000
Message-ID: <43865.c415964790@nixpkgs.nixlore.dev>
In-Reply-To: <43865@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#issuecomment-415964790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43865&attempt_id=fcea2f45-e5ad-4889-bd06-3874e5c6b1fb)

Attempted: futhark

Partial log (click to expand)
```
shrinking /nix/store/fnrkf3pc4gf6bqmgy6n7xmar0fi8pcmm-futhark-0.6.2/bin/futhark-pyopencl
shrinking /nix/store/fnrkf3pc4gf6bqmgy6n7xmar0fi8pcmm-futhark-0.6.2/lib/ghc-8.4.3/futhark-0.6.2/HSfuthark-0.6.2-FbXK1P8KWFK3P10QxD4Fxt.o
wrong ELF type
shrinking /nix/store/fnrkf3pc4gf6bqmgy6n7xmar0fi8pcmm-futhark-0.6.2/lib/ghc-8.4.3/x86_64-linux-ghc-8.4.3/libHSfuthark-0.6.2-FbXK1P8KWFK3P10QxD4Fxt-ghc8.4.3.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnrkf3pc4gf6bqmgy6n7xmar0fi8pcmm-futhark-0.6.2/lib  /nix/store/fnrkf3pc4gf6bqmgy6n7xmar0fi8pcmm-futhark-0.6.2/bin
patching script interpreter paths in /nix/store/fnrkf3pc4gf6bqmgy6n7xmar0fi8pcmm-futhark-0.6.2
checking for references to /build in /nix/store/fnrkf3pc4gf6bqmgy6n7xmar0fi8pcmm-futhark-0.6.2...
wrong ELF type
/nix/store/fnrkf3pc4gf6bqmgy6n7xmar0fi8pcmm-futhark-0.6.2
```
