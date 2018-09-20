From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.3 -> 1.8.0
Date: Thu, 20 Sep 2018 09:30:06 +0000
Message-ID: <46938.c423111478@nixpkgs.nixlore.dev>
In-Reply-To: <46938@nixpkgs.nixlore.dev>
References: <46938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46938#issuecomment-423111478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46938&attempt_id=f5a8fae9-3a03-4045-8c60-23154b53ab59)

Attempted: unbound

Partial log (click to expand)
```
cannot build derivation '/nix/store/gf2kqgkp29kl7dm54wil5i70fhi35gjc-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hjhxs02ilkwah7zvkrpzyk5hmjswpbkk-nettle-3.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8vahfvw3hsrrnwl8hagn23y5wfnkzma8-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/v1isj4bfggjmg742l6crhj76d5xcb87n-libevent-2.1.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/q3hic5qy9ahmk4rx4w79lrb1rr84j839-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vbb7d8gvyq40x3917hrbfn7q6nl3xd94-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jxv994dmlciv5d24cljf2akgvvg9wcsh-curl-7.61.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/dc8p5jp583vkgf78wg1zqg8ha9lk2x1g-unbound-1.8.0.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/v497lhkg6lh25m8yqs0zpv2lq06ssdln-unbound-1.8.0.drv': 8 dependencies couldn't be built
error: build of '/nix/store/v497lhkg6lh25m8yqs0zpv2lq06ssdln-unbound-1.8.0.drv' failed
```
