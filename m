From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: enable python command
Date: Sat, 05 May 2018 21:17:19 +0000
Message-ID: <39919.c386835629@nixpkgs.nixlore.dev>
In-Reply-To: <39919@nixpkgs.nixlore.dev>
References: <39919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39919#issuecomment-386835629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39919&attempt_id=ac413127-1596-4afc-969c-90b7c63795db)

Attempted: ledger

Partial log (click to expand)
```
'/nix/store/6a9ry0hmysbb0xgplpwrhlpfh636ibkd-source/lisp/ledger-state.el' -> '/nix/store/81094jaib021s69xp1viyk340klnmiw9-ledger-3.1.1/share/emacs/site-lisp/ledger-state.el'
'/nix/store/6a9ry0hmysbb0xgplpwrhlpfh636ibkd-source/lisp/ledger-test.el' -> '/nix/store/81094jaib021s69xp1viyk340klnmiw9-ledger-3.1.1/share/emacs/site-lisp/ledger-test.el'
'/nix/store/6a9ry0hmysbb0xgplpwrhlpfh636ibkd-source/lisp/ledger-texi.el' -> '/nix/store/81094jaib021s69xp1viyk340klnmiw9-ledger-3.1.1/share/emacs/site-lisp/ledger-texi.el'
'/nix/store/6a9ry0hmysbb0xgplpwrhlpfh636ibkd-source/lisp/ledger-xact.el' -> '/nix/store/81094jaib021s69xp1viyk340klnmiw9-ledger-3.1.1/share/emacs/site-lisp/ledger-xact.el'
post-installation fixup
gzipping man pages under /nix/store/81094jaib021s69xp1viyk340klnmiw9-ledger-3.1.1/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/81094jaib021s69xp1viyk340klnmiw9-ledger-3.1.1/lib  /nix/store/81094jaib021s69xp1viyk340klnmiw9-ledger-3.1.1/bin
patching script interpreter paths in /nix/store/81094jaib021s69xp1viyk340klnmiw9-ledger-3.1.1
/nix/store/81094jaib021s69xp1viyk340klnmiw9-ledger-3.1.1
```
