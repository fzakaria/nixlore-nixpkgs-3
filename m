From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Sun, 26 Aug 2018 21:21:15 +0000
Message-ID: <43865.c416073170@nixpkgs.nixlore.dev>
In-Reply-To: <43865@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#issuecomment-416073170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43865&attempt_id=dfcfb790-8473-4608-9e46-2eee992689f7)

Attempted: haskell-ci

Partial log (click to expand)
```
shrinking /nix/store/0kywcfzmh7i45ghlpi8aj02169jql41s-haskell-ci-0.1.0.0/lib/ghc-8.4.3/x86_64-linux-ghc-8.4.3/libHShaskell-ci-0.1.0.0-EBKi8ExE7u348eGLhGiO3w-ghc8.4.3.so
shrinking /nix/store/0kywcfzmh7i45ghlpi8aj02169jql41s-haskell-ci-0.1.0.0/lib/ghc-8.4.3/haskell-ci-0.1.0.0/HShaskell-ci-0.1.0.0-EBKi8ExE7u348eGLhGiO3w.o
wrong ELF type
shrinking /nix/store/0kywcfzmh7i45ghlpi8aj02169jql41s-haskell-ci-0.1.0.0/bin/make-travis-yml
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0kywcfzmh7i45ghlpi8aj02169jql41s-haskell-ci-0.1.0.0/lib  /nix/store/0kywcfzmh7i45ghlpi8aj02169jql41s-haskell-ci-0.1.0.0/bin
patching script interpreter paths in /nix/store/0kywcfzmh7i45ghlpi8aj02169jql41s-haskell-ci-0.1.0.0
checking for references to /build in /nix/store/0kywcfzmh7i45ghlpi8aj02169jql41s-haskell-ci-0.1.0.0...
wrong ELF type
/nix/store/0kywcfzmh7i45ghlpi8aj02169jql41s-haskell-ci-0.1.0.0
```
