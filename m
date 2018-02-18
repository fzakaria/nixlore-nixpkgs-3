From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial cross-compilation support for RISC-V
Date: Sun, 18 Feb 2018 14:53:09 +0000
Message-ID: <35092.c366521560@nixpkgs.nixlore.dev>
In-Reply-To: <35092@nixpkgs.nixlore.dev>
References: <35092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35092#issuecomment-366521560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35092&attempt_id=9d969dec-014e-4167-b7f6-598acfcabebb)

Partial log (click to expand)
```
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
All tests succeeded
/nix/store/9c2vy77i4m1vs0gvvy7kxq27019s3vs9-boehm-gc-7.6.4
/nix/store/gg1zx5isllnikmb8sdw1r3syvgd44371-busybox-1.28.0
/nix/store/ssg44zkv00g531qx790zk3pvfpw0cg4f-gnumake-4.2.1
/nix/store/d3l8nf0xmhmsl23a8i08lw9yhfq2r8db-libatomic_ops-7.6.2
/nix/store/krdvn7jj8sq0yb5kd0adyyr6r0v0knjv-nix-2.0pre5951_690ac7c9
/nix/store/xlg0qpv6ma7gv7r25yrjih1kknyprw7q-pcre-8.41-bin
```
