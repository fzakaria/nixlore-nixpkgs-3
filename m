From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial cross-compilation support for RISC-V
Date: Sun, 18 Feb 2018 10:09:38 +0000
Message-ID: <35092.c366505285@nixpkgs.nixlore.dev>
In-Reply-To: <35092@nixpkgs.nixlore.dev>
References: <35092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35092#issuecomment-366505285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35092&attempt_id=77c3aee8-8688-438b-a447-1ef2f7a430d1)

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
/nix/store/89r6xyr36sn3jz7skkb3dlaf12xkzzpf-boehm-gc-7.6.4
/nix/store/gg1zx5isllnikmb8sdw1r3syvgd44371-busybox-1.28.0
/nix/store/zgz0pxbs0lg5k976459jl11hjqv0k15b-libatomic_ops-7.6.2
/nix/store/vivy1pybfbi91j7chrk42pin5ypmcrmg-nix-2.0pre5951_690ac7c9
/nix/store/xlg0qpv6ma7gv7r25yrjih1kknyprw7q-pcre-8.41-bin
/nix/store/y9p80byj23jxh84xga8mwjfn7dlkshxx-qemu-2.11.50pre58771_af435b709d
```
