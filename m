From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix attrname, add sagemath alias (18.09)
Date: Mon, 29 Oct 2018 09:49:08 +0000
Message-ID: <49249.c433848237@nixpkgs.nixlore.dev>
In-Reply-To: <49249@nixpkgs.nixlore.dev>
References: <49249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49249#issuecomment-433848237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49249&attempt_id=e287fd81-974a-44bc-9bcc-3e71be90c178)

Attempted: sage

Partial log (click to expand)
```
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/matrix/matrix_generic_sparse.pyx
    [77 tests, 0.33 s]
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/matrix/matrix_generic_sparse.pxd
    [0 tests, 0.00 s]
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/matrix/matrix_gf2e_dense.pxd
    [0 tests, 0.00 s]
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/matrix/matrix_gap.pyx
building of '/nix/store/xbbvnnbrrx7vc0zqgaiasclncwg0b9ii-sage-tests-8.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/12h7bk9kz7c46a7ganfaqij0hywbipbz-sage-8.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/12h7bk9kz7c46a7ganfaqij0hywbipbz-sage-8.3.drv' failed
```
