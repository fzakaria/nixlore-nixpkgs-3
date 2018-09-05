From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, bintools-wrapper: simply symlink man and info outputs
Date: Wed, 05 Sep 2018 20:43:19 +0000
Message-ID: <46115.c418874716@nixpkgs.nixlore.dev>
In-Reply-To: <46115@nixpkgs.nixlore.dev>
References: <46115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46115#issuecomment-418874716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46115&attempt_id=df2960ef-25fc-403f-8b99-1609cff90a21)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/jb7f4mp8khpx4fx7q6v0nidx1knp81yp-help2man-1.47.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yd28k8r0n508s7j8dbkxh8xrfc8dw5yn-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3yi3yyjydrjskyfywsiws06g42li2nqn-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0yn6nb6lmhgv9irbd3pa4ggcn19y4ddl-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1aw3mqyfxsajbp2ix99pkn20jq03idin-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xjzhrrxnsbxrw12nss87jalhqr81ax9a-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0wzha0mh4fprn5lqynhfbxhlf82h2kqk-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pvcngc8ahsyqyw4h2gk9kzyn8zrmqiwm-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/34ml5g2b9w3sirhs3qh6352y5b6p3jla-stdenv-linux.drv': 25 dependencies couldn't be built
error: build of '/nix/store/34ml5g2b9w3sirhs3qh6352y5b6p3jla-stdenv-linux.drv' failed
```
