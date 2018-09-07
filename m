From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: re-add pkg-config aliases
Date: Fri, 07 Sep 2018 20:57:47 +0000
Message-ID: <46337.c419563817@nixpkgs.nixlore.dev>
In-Reply-To: <46337@nixpkgs.nixlore.dev>
References: <46337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46337#issuecomment-419563817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46337&attempt_id=16a3f923-71fe-48a6-8725-110bf5c98027)

Attempted: sage

Partial log (click to expand)
```
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/matrix/matrix_real_double_dense.pxd
    [0 tests, 0.00 s]
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/matrix/matrix_mod2_dense.pyx
    [339 tests, 16.69 s]
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/matrix/matrix_sparse.pxd
    [0 tests, 0.00 s]
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/matrix/matrix_sparse.pyx
building of '/nix/store/80jx6rlm5j924d18710c4w8fprprb0wr-sage-8.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/jck8s1z29n21nyzfnycklw9siczas0n6-sage-wrapper-8.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jck8s1z29n21nyzfnycklw9siczas0n6-sage-wrapper-8.3.drv' failed
```
