From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granite: 5.1.0 -> 5.2.0
Date: Fri, 02 Nov 2018 18:05:32 +0000
Message-ID: <49648.c435462748@nixpkgs.nixlore.dev>
In-Reply-To: <49648@nixpkgs.nixlore.dev>
References: <49648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49648#issuecomment-435462748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49648&attempt_id=8cd1ab57-b794-4c3a-b692-09179b559db0)

Attempted: regextester, notejot, taxi, hashit, spice-up, bookworm, tootle, transporter, aesop, vocal, quilter, nasc, sequeler

The following builds were skipped because they don't evaluate on aarch64-linux: deepin-wm

Partial log (click to expand)
```
cannot build derivation '/nix/store/kbkry5pblf2vy47g20xqr9m8l0kwlyxb-sequeler-0.6.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sq03rcgxas4gwwqif6915jsgf9ryvq5b-spice-up-1.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mkvvv2jp5hgxcl6lh52q46c0nnbygzs2-taxi-0.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6ryh4r8nk4a4jwrwbb8c8wimkqhpi1pr-tootle-0.1.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rd9bjkjd51ffn5kbpdi09i9h93y23d0b-Transporter-1.3.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9ayx7qr2d5k816pmh1kx6gkhr8hfsli3-webkitgtk-2.20.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f38p2g6la7gg8gwyd0c4nspjkvvsi3ha-bookworm-1.0.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zc9zccvfl9v3m3pfi5k4l00619k03j8k-quilter-1.6.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hvp8mw4yasp58vpvrbgziznyr9qpjrzs-vocal-2.2.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/0y0iii8a2b29clknbvg01z4a1d9ixd5w-notejot-1.4.5.drv', '/nix/store/6ryh4r8nk4a4jwrwbb8c8wimkqhpi1pr-tootle-0.1.5.drv', '/nix/store/abk1xja6hhcxsiajlfxl2529086lyn1z-nasc-0.4.7.drv', '/nix/store/bjbxvy97vm3c9mjydla2cpc8mxkn1l0d-regextester-0.1.7.drv', '/nix/store/f38p2g6la7gg8gwyd0c4nspjkvvsi3ha-bookworm-1.0.0.drv', '/nix/store/hvp8mw4yasp58vpvrbgziznyr9qpjrzs-vocal-2.2.0.drv', '/nix/store/kbkry5pblf2vy47g20xqr9m8l0kwlyxb-sequeler-0.6.3.drv', '/nix/store/kpdw7r7424668f32rgpz3imqw89d6sqf-hashit-0.2.0.drv', '/nix/store/mkvvv2jp5hgxcl6lh52q46c0nnbygzs2-taxi-0.0.1.drv', '/nix/store/rd9bjkjd51ffn5kbpdi09i9h93y23d0b-Transporter-1.3.3.drv', '/nix/store/sq03rcgxas4gwwqif6915jsgf9ryvq5b-spice-up-1.3.2.drv', '/nix/store/zc9zccvfl9v3m3pfi5k4l00619k03j8k-quilter-1.6.3.drv', '/nix/store/zr0nxm3a4ga7wpdm27k00qc5waxi5axw-aesop-1.0.5.drv' failed
```
