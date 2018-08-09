From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: 0.26.0 -> 0.26.6, 0.27.3 -> 0.27.4
Date: Thu, 09 Aug 2018 09:58:00 +0000
Message-ID: <44625.c411704697@nixpkgs.nixlore.dev>
In-Reply-To: <44625@nixpkgs.nixlore.dev>
References: <44625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44625#issuecomment-411704697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44625&attempt_id=2ca4fea8-7a5d-4209-8a2c-6b26f184d7bf)

Attempted: libgit2, libgit2_0_27

Partial log (click to expand)
```
checking for ncursesw/ncurses.h... yes
checking ncursesw/term.h usability... yes
checking ncursesw/term.h presence... yes
checking for ncursesw/term.h... yes
configure: error: wide-char support enabled, but non-wide ncurses selects
builder for '/nix/store/mgns6vqj3c42ykml5cligxx57isy0jbx-util-linux-2.32.1.drv' failed with exit code 1
cannot build derivation '/nix/store/9mvv6q4sm2ppv91q4994l3gzfjwlwf62-http-parser-2.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iichd6mbaaxak489i5d3falaykf8syxf-libgit2-0.26.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ppkq688mpxss228vrh8yww555kgsa2bi-libgit2-0.27.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/iichd6mbaaxak489i5d3falaykf8syxf-libgit2-0.26.6.drv', '/nix/store/ppkq688mpxss228vrh8yww555kgsa2bi-libgit2-0.27.4.drv' failed
```
