From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: 0.26.0 -> 0.26.6, 0.27.3 -> 0.27.4
Date: Tue, 07 Aug 2018 19:37:26 +0000
Message-ID: <44625.c411176286@nixpkgs.nixlore.dev>
In-Reply-To: <44625@nixpkgs.nixlore.dev>
References: <44625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44625#issuecomment-411176286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44625&attempt_id=f02f358d-3865-4ad6-a617-0e5b205768db)

Attempted: libgit2, libgit2_0_27

Partial log (click to expand)
```
checking for ncursesw/ncurses.h... yes
checking ncursesw/term.h usability... yes
checking ncursesw/term.h presence... yes
checking for ncursesw/term.h... yes
configure: error: wide-char support enabled, but non-wide ncurses selects
builder for '/nix/store/y38b2kjmb6ysg74mh2qcir4vaflp0c5z-util-linux-2.32.1.drv' failed with exit code 1
cannot build derivation '/nix/store/w4s6hhmfm51x2c86sxlfaya00kpp8w6v-http-parser-2.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9fhbss8x9mnlvcf343ds0j08y07x3hfl-libgit2-0.26.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5c9f7csmrryxb4gn1w6qdx09j1k2h03k-libgit2-0.27.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5c9f7csmrryxb4gn1w6qdx09j1k2h03k-libgit2-0.27.4.drv', '/nix/store/9fhbss8x9mnlvcf343ds0j08y07x3hfl-libgit2-0.26.6.drv' failed
```
