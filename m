From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial cross-compilation support for RISC-V
Date: Sun, 18 Feb 2018 14:21:23 +0000
Message-ID: <35092.c366519525@nixpkgs.nixlore.dev>
In-Reply-To: <35092@nixpkgs.nixlore.dev>
References: <35092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35092#issuecomment-366519525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35092&attempt_id=95dec667-0265-49eb-b0e7-c8c725ec3a00)

Partial log (click to expand)
```
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
All tests succeeded
/nix/store/xh57h2c4dvhvfssf3fj5gy0vpk0j74li-boehm-gc-7.6.4
/nix/store/n3m5p5a8jzzc4ayzd36jypnyjfdrqiy0-busybox-1.28.0
/nix/store/qgcjwcqi7h8br5ka34m77gkdgnr618xg-gnumake-4.2.1
/nix/store/gkw12mqi9s3idzxi8ik5saws2a6lc6k5-libatomic_ops-7.6.2
/nix/store/r898lhymi3bn2mhlqcz9cm1kqgfp8yg1-nix-2.0pre5951_690ac7c9
/nix/store/pjjas9yri9jhgaxk1ig71r7m90hvwbqw-pcre-8.41-bin
/nix/store/zcpzxxrzj8h0w1y5q29vjma5qjwf5hxj-qemu-2.11.50pre58771_af435b709d
```
