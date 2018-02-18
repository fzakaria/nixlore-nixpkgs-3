From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial cross-compilation support for RISC-V
Date: Sun, 18 Feb 2018 08:04:17 +0000
Message-ID: <35092.c366499187@nixpkgs.nixlore.dev>
In-Reply-To: <35092@nixpkgs.nixlore.dev>
References: <35092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35092#issuecomment-366499187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35092&attempt_id=87cdd3f0-6afd-462c-94ee-e5de1bc29f38)

Partial log (click to expand)
```
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
All tests succeeded
/nix/store/89r6xyr36sn3jz7skkb3dlaf12xkzzpf-boehm-gc-7.6.4
/nix/store/gg1zx5isllnikmb8sdw1r3syvgd44371-busybox-1.28.0
/nix/store/zgz0pxbs0lg5k976459jl11hjqv0k15b-libatomic_ops-7.6.2
/nix/store/vivy1pybfbi91j7chrk42pin5ypmcrmg-nix-2.0pre5951_690ac7c9
/nix/store/xlg0qpv6ma7gv7r25yrjih1kknyprw7q-pcre-8.41-bin
```
