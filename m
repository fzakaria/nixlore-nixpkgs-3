From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14.1 -> 1.15
Date: Sun, 24 Jun 2018 19:07:02 +0000
Message-ID: <42263.c399779731@nixpkgs.nixlore.dev>
In-Reply-To: <42263@nixpkgs.nixlore.dev>
References: <42263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42263#issuecomment-399779731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42263&attempt_id=4de75530-1995-4aab-9bb1-b0ffc7877c16)

Attempted: nix

Partial log (click to expand)
```
cannot build derivation '/nix/store/nkkfp88ca5q4qgihzi1rbg2l2dn0yngl-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/ag9f8smim1zxivs2jf2j5pyf3qm4vyyn-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1m4xs9nxzh4wha1c6g68l7x6qh1hxvif-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5cbpkhmqcss1bpbqm1mpms7v66dwnsg8-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/qlh3wdrh53kh65b0fmy36ysswlswiwlm-libuv-1.20.3.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/v38438ca4cggqzxap50lcpmrs1nzv00n-cmake-3.11.2.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/vmnd9qihz5sfa7la9vga57licnvxy4ym-aws-sdk-cpp-1.4.65.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/yy64vjv4dqrsms3gbcspz749zvqn089i-brotli-1.0.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/n322qsn3bhp81vi5zyn5nca9lgr9rwd6-nix-2.0.4.drv': 12 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/n322qsn3bhp81vi5zyn5nca9lgr9rwd6-nix-2.0.4.drv' failed
```
