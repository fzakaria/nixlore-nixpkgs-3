From: "jdevoto" <jdevoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Sat, 20 Jul 2019 16:45:57 +0000
Message-ID: <49206.c513482252@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-513482252
X-GitHub-Login: jdevoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same problem. I am using linux Mint 19 and stack version 2.1.3. ghc version 8.6.5.
Any help is welcomed. I get

--  While building package haskell-gi-0.21.5 using:
      /home/jorge/.stack/setup-exe-cache/x86_64-linux/Cabal-simple_mPHDZzAJ_2.4.0.1_ghc-8.6.5 --builddir=.stack-work/dist/x86_64-linux/Cabal-2.4.0.1 configure --user --package-db=clear --package-db=global --package-db=/home/jorge/.stack/snapshots/x86_64-linux/91ebd899bce2a0b8d1c3cb377be2d3dc1c792aca539e4e193481b0124dadf70f/8.6.5/pkgdb --libdir=/home/jorge/.stack/snapshots/x86_64-linux/91ebd899bce2a0b8d1c3cb377be2d3dc1c792aca539e4e193481b0124dadf70f/8.6.5/lib --bindir=/home/jorge/.stack/snapshots/x86_64-linux/91ebd899bce2a0b8d1c3cb377be2d3dc1c792aca539e4e193481b0124dadf70f/8.6.5/bin --datadir=/home/jorge/.stack/snapshots/x86_64-linux/91ebd899bce2a0b8d1c3cb377be2d3dc1c792aca539e4e193481b0124dadf70f/8.6.5/share --libexecdir=/home/jorge/.stack/snapshots/x86_64-linux/91ebd899bce2a0b8d1c3cb377be2d3dc1c792aca539e4e193481b0124dadf70f/8.6.5/libexec --sysconfdir=/home/jorge/.stack/snapshots/x86_64-linux/91ebd899bce2a0b8d1c3cb377be2d3dc1c792aca539e4e193481b0124dadf70f/8.6.5/etc --docdir=/home/jorge/.stack/snapshots/x86_64-linux/91ebd899bce2a0b8d1c3cb377be2d3dc1c792aca539e4e193481b0124dadf70f/8.6.5/doc/haskell-gi-0.21.5 --htmldir=/home/jorge/.stack/snapshots/x86_64-linux/91ebd899bce2a0b8d1c3cb377be2d3dc1c792aca539e4e193481b0124dadf70f/8.6.5/doc/haskell-gi-0.21.5 --haddockdir=/home/jorge/.stack/snapshots/x86_64-linux/91ebd899bce2a0b8d1c3cb377be2d3dc1c792aca539e4e193481b0124dadf70f/8.6.5/doc/haskell-gi-0.21.5 --dependency=Cabal=Cabal-2.4.1.0-4t2ut7bCQNuEj8DDES6BZk --dependency=attoparsec=attoparsec-0.13.2.2-6XZWdvg7dAKGuzy18iXIM3 --dependency=base=base-4.12.0.0 --dependency=bytestring=bytestring-0.10.8.2 --dependency=containers=containers-0.6.0.1 --dependency=directory=directory-1.3.3.0 --dependency=filepath=filepath-1.4.2.1 --dependency=haskell-gi-base=haskell-gi-base-0.21.5-B7L3HQFSPkOFeLcsLCK63O --dependency=mtl=mtl-2.2.2 --dependency=pretty-show=pretty-show-1.9.5-4s9IVBWSe01IF3L4DDRCg8 --dependency=process=process-1.6.5.0 --dependency=regex-tdfa=regex-tdfa-1.2.3.2-LSpIJtcdqVBF6YmuXDgkYa --dependency=safe=safe-0.3.17-43oyx4B630gDZMbTh3Ttji --dependency=text=text-1.2.3.1 --dependency=transformers=transformers-0.5.6.2 --dependency=xdg-basedir=xdg-basedir-0.2.2-5JeadMzUyJb8NlvsA3m40x --dependency=xml-conduit=xml-conduit-1.8.0.1-yjX93nFqeiGJDLaI0qdo6 --exact-configuration --ghc-option=-fhide-source-paths
    Process exited with code: ExitFailure 1
