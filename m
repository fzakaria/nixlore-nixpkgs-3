From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.1.0 -> 3.1.1
Date: Fri, 11 May 2018 07:00:54 +0000
Message-ID: <40317.c388278920@nixpkgs.nixlore.dev>
In-Reply-To: <40317@nixpkgs.nixlore.dev>
References: <40317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40317#issuecomment-388278920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40317&attempt_id=1acd6292-666b-491c-b30d-eff8a75dd9de)

Attempted: sundials

Partial log (click to expand)
```
shrinking /nix/store/kw3wb2n0raw4lw5z8wc22vdfhpahvbrp-sundials-3.1.1/lib/libsundials_sunlinsoldense.so.1.1.1
shrinking /nix/store/kw3wb2n0raw4lw5z8wc22vdfhpahvbrp-sundials-3.1.1/lib/libsundials_sunlinsolband.so.1.1.1
shrinking /nix/store/kw3wb2n0raw4lw5z8wc22vdfhpahvbrp-sundials-3.1.1/lib/libsundials_sunmatrixsparse.so.1.1.1
shrinking /nix/store/kw3wb2n0raw4lw5z8wc22vdfhpahvbrp-sundials-3.1.1/lib/libsundials_sunmatrixband.so.1.1.1
shrinking /nix/store/kw3wb2n0raw4lw5z8wc22vdfhpahvbrp-sundials-3.1.1/lib/libsundials_sunmatrixdense.so.1.1.1
shrinking /nix/store/kw3wb2n0raw4lw5z8wc22vdfhpahvbrp-sundials-3.1.1/lib/libsundials_nvecserial.so.3.1.1
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kw3wb2n0raw4lw5z8wc22vdfhpahvbrp-sundials-3.1.1/lib
patching script interpreter paths in /nix/store/kw3wb2n0raw4lw5z8wc22vdfhpahvbrp-sundials-3.1.1
checking for references to /build in /nix/store/kw3wb2n0raw4lw5z8wc22vdfhpahvbrp-sundials-3.1.1...
```
