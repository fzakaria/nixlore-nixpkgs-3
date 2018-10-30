From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc6: 6.4.0 -> 6.5.0
Date: Tue, 30 Oct 2018 12:51:36 +0000
Message-ID: <49455.c434288535@nixpkgs.nixlore.dev>
In-Reply-To: <49455@nixpkgs.nixlore.dev>
References: <49455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49455#issuecomment-434288535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49455&attempt_id=4fc5a34a-0ebb-4d60-b039-8d3e8254f181)

Attempted: pkgsMusl.gcc6

Partial log (click to expand)
```
cannot build derivation '/nix/store/r1cdfghzk30hajx2y0hfr2641nxhx1fs-libkrb5-1.15.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/da49zlpnihrc93ay1xg4ybkdfi3h8sh2-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3jrp9allx8j6dbcr3wxpr8nqg9rqr6h3-mpfr-4.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/phqsmkbd86ki43yz2p8d5asr0x2fkks0-nghttp2-1.34.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/l85kcnvkx4gnsvny4n7rv3y8ks11iyh6-curl-7.61.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/aar6zymv01d72igjwan3srsm5ql5xspc-libmpc-1.1.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vixhmm4ls04wyv9nw77rjz91ldmjv5h0-gcc-6.5.0.tar.xz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/8k3qk2lsaycvylrmz3r8qxf980scqvr1-gcc-6.5.0.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/9fzfjjs1isyg464slg0pjrc5z53529y9-gcc-wrapper-6.5.0.drv': 8 dependencies couldn't be built
error: build of '/nix/store/9fzfjjs1isyg464slg0pjrc5z53529y9-gcc-wrapper-6.5.0.drv' failed
```
