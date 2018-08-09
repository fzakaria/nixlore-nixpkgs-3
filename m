From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: 0.26.0 -> 0.26.6, 0.27.3 -> 0.27.4
Date: Thu, 09 Aug 2018 11:20:04 +0000
Message-ID: <44625.c411724346@nixpkgs.nixlore.dev>
In-Reply-To: <44625@nixpkgs.nixlore.dev>
References: <44625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44625#issuecomment-411724346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44625&attempt_id=4f97a91d-7d59-4433-81b7-110dbeac4080)

Attempted: libgit2, libgit2_0_27

Partial log (click to expand)
```
checking for ncursesw/ncurses.h... yes
checking ncursesw/term.h usability... yes
checking ncursesw/term.h presence... yes
checking for ncursesw/term.h... yes
configure: error: wide-char support enabled, but non-wide ncurses selects
builder for '/nix/store/2q94zab05qlr3a8jny0a77h4fkfvr44d-util-linux-2.32.1.drv' failed with exit code 1
cannot build derivation '/nix/store/ffq4l5qff4pibvllqkvnjd4wypfc2nir-http-parser-2.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9jxbvz7l6rk2x222fhskl399kgns8k40-libgit2-0.26.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j3ag99khz395v5sn9q4759pgc6hb9gzi-libgit2-0.27.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9jxbvz7l6rk2x222fhskl399kgns8k40-libgit2-0.26.6.drv', '/nix/store/j3ag99khz395v5sn9q4759pgc6hb9gzi-libgit2-0.27.4.drv' failed
```
