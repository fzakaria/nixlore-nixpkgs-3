From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14.1 -> 1.15
Date: Sun, 24 Jun 2018 17:57:41 +0000
Message-ID: <42263.c399774935@nixpkgs.nixlore.dev>
In-Reply-To: <42263@nixpkgs.nixlore.dev>
References: <42263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42263#issuecomment-399774935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42263&attempt_id=eae3d368-7ba5-4565-a85f-4554edcc188a)

Attempted: gdbm

Partial log (click to expand)
```
cannot build derivation '/nix/store/jnhvbnsjswjcyj917f9wfcjg3ib9rxqv-libev-4.24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ynzvfmz61l29ypy5k986qbdz2w175nc8-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/sn9br47gbsv87f0d6har45spv2a0bpyc-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/77dq0kg54c6mdnxjikxy4xl21iccjji1-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zq6ssr7zx4rw4dsy5qv8dz47kbjxyzcj-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cqkddf6wxvba1ilqj1ygv1vvah9v3gz4-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/i5bniw5by61f27hghf7gah5ahvhck7hs-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/s6byh2lm2hlbr90xw1w0f28lj2nffhf8-gdbm-1.15.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jsihqc91akc0nxnkb0bfpby4sd8nsdfp-gdbm-1.15.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jsihqc91akc0nxnkb0bfpby4sd8nsdfp-gdbm-1.15.drv' failed
```
