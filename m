From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial cross-compilation support for RISC-V
Date: Sun, 18 Feb 2018 07:59:47 +0000
Message-ID: <35092.c366498999@nixpkgs.nixlore.dev>
In-Reply-To: <35092@nixpkgs.nixlore.dev>
References: <35092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35092#issuecomment-366498999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35092&attempt_id=edcda43d-ba1d-473a-b17a-155eab4e5503)

Partial log (click to expand)
```
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
All tests succeeded
/nix/store/ijdwa720w7blmf0393ir77zi9hd8lv27-boehm-gc-7.6.4
/nix/store/n3m5p5a8jzzc4ayzd36jypnyjfdrqiy0-busybox-1.28.0
/nix/store/b88xihjy5gsm1nakdj75wwxj631g7psb-libatomic_ops-7.6.2
/nix/store/j6nxvcvrwq4jy1kl26jqsdd87c68ilnp-nix-2.0pre5951_690ac7c9
/nix/store/pjjas9yri9jhgaxk1ig71r7m90hvwbqw-pcre-8.41-bin
```
