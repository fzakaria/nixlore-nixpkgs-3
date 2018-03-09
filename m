From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: 3.1.6 -> 4.0.1
Date: Fri, 09 Mar 2018 10:58:52 +0000
Message-ID: <36620.c371781642@nixpkgs.nixlore.dev>
In-Reply-To: <36620@nixpkgs.nixlore.dev>
References: <36620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36620#issuecomment-371781642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36620&attempt_id=34bb35c7-a49a-4ff3-8361-831d293d109f)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/877aai9w1zklhk68wnbjkfwypgkpkfrk-pkg-config-0.29.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/szrc2wy2p6kacxdlhs9ixdafakr1lhrf-gmp-6.1.2.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/hjya1idilzrqzyagjlf4k664riivfwrz-openssl-1.0.2n.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/qcl6rwgnqqlhirvypb68ahxijwc514m9-libkrb5-1.15.2.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/55xfknznhjbll5s0sfcjrminzk4n2jjx-libssh2-1.8.0.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/6h0l79b46nddq7df96zn8qxcp9q1qhgc-nghttp2-1.24.0.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/yp0r6hkwl8yv09121h0s5yrjs6zqksk1-curl-7.58.0.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/v9q42fzxzs5kkqi88wgpkmlz73yjywnz-mpfr-4.0.1.tar.xz.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/rk6m5zinll6ki33f1jsif9mdqc1ys0x5-mpfr-4.0.1.drv’: 4 dependencies couldn't be built
error: build of ‘/nix/store/rk6m5zinll6ki33f1jsif9mdqc1ys0x5-mpfr-4.0.1.drv’ failed
```
