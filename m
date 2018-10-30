From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc6: 6.4.0 -> 6.5.0
Date: Tue, 30 Oct 2018 12:52:10 +0000
Message-ID: <49455.c434288741@nixpkgs.nixlore.dev>
In-Reply-To: <49455@nixpkgs.nixlore.dev>
References: <49455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49455#issuecomment-434288741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49455&attempt_id=421ac80b-6423-4ac5-8ab4-b55d297a449e)

Attempted: gcc6

Partial log (click to expand)
```
cannot build derivation '/nix/store/25nxzwm07qm3bcp2qpkvs9p4kb719pqp-libmpc-1.1.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/8mv0bvn7m8mjap5ijhhn1mia5znw13lh-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xzhpz9w0fxbim1cpj3jjcnb1fz16hpdx-texinfo-6.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/2x173qiz1pbhl90khmkjm3gy7f0g68pb-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/a6wx9bwk4m7rdqr9m2hrkkx3nk5ywxp1-nghttp2-1.34.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/8ii8025g2krqb3k80p7n1cyxrhqpk3yi-curl-7.61.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vg0i4mfarqc8c61crp5sgl6fapfy14g6-gcc-6.5.0.tar.xz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/g08ab3v970fazbywnfh7dfp6mnwb50xa-gcc-6.5.0.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/4ll70fpy3ahxyf8yv4r2gkcm37pllcm3-gcc-wrapper-6.5.0.drv': 7 dependencies couldn't be built
error: build of '/nix/store/4ll70fpy3ahxyf8yv4r2gkcm37pllcm3-gcc-wrapper-6.5.0.drv' failed
```
