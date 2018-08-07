From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: 0.26.0 -> 0.26.6, 0.27.3 -> 0.27.4
Date: Tue, 07 Aug 2018 18:56:59 +0000
Message-ID: <44625.c411164454@nixpkgs.nixlore.dev>
In-Reply-To: <44625@nixpkgs.nixlore.dev>
References: <44625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44625#issuecomment-411164454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44625&attempt_id=1bf01536-7b85-4aa0-9e2f-dc0cc1603127)

Attempted: libgit2, libgit2_0_27

Partial log (click to expand)
```
checking for ncursesw/ncurses.h... yes
checking ncursesw/term.h usability... yes
checking ncursesw/term.h presence... yes
checking for ncursesw/term.h... yes
configure: error: wide-char support enabled, but non-wide ncurses selects
builder for '/nix/store/bdlljg87swl1mrmrj3cyjnzzq7xilmz2-util-linux-2.32.1.drv' failed with exit code 1
cannot build derivation '/nix/store/srjdk2c62hjaw1h40sjvqchpz63mv4kn-http-parser-2.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3m2x6b9aq48n6rwikrwv2w4vy667ckfv-libgit2-0.26.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z8sxwfn3vcrdl9y7l7hgy7z6g7h58syn-libgit2-0.27.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3m2x6b9aq48n6rwikrwv2w4vy667ckfv-libgit2-0.26.6.drv', '/nix/store/z8sxwfn3vcrdl9y7l7hgy7z6g7h58syn-libgit2-0.27.4.drv' failed
```
