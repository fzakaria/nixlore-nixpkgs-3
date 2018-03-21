From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc - statically linked closure-size
Date: Wed, 21 Mar 2018 17:45:04 +0000
Message-ID: <34376.c375034564@nixpkgs.nixlore.dev>
In-Reply-To: <34376@nixpkgs.nixlore.dev>
References: <34376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-375034564
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output of nix2:

```
$ nix why-depends nixpkgs.pandoc nixpkgs.ghc
/nix/store/fcn6xyp22g7dyp7aaxkgcava7416kncy-pandoc-2.1.2
╚═══bin/pandoc: ….pandoc_types_bindir./nix/store/ghjrl4kznrfy2l89b5yb94gb60rxb7w1-pandoc-types-1.17.3.1/bin.pando…
    => /nix/store/ghjrl4kznrfy2l89b5yb94gb60rxb7w1-pandoc-types-1.17.3.1
    ╚═══lib/ghc-8.2.2/x86_64-linux-ghc-8.2.2/libHSpandoc-types-1.17.3.1-BSXOOhfaVkXLfdhdUSFk6O-ghc8.2.2.so: …6_64-linux-ghc-8.2.2:/nix/store/g9baqjsh28swdy6mvvp4hp2by8xvd7af-ghc-8.2.2/lib/ghc-8.2.2/array-0…
        => /nix/store/g9baqjsh28swdy6mvvp4hp2by8xvd7af-ghc-8.2.2
```
