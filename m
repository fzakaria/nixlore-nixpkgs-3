From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deriving compat was unneeded and prohibitive
Date: Fri, 20 Apr 2018 18:17:46 +0000
Message-ID: <39269.c383180458@nixpkgs.nixlore.dev>
In-Reply-To: <39269@nixpkgs.nixlore.dev>
References: <39269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39269#issuecomment-383180458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39269&attempt_id=ed742fe7-7b66-4e82-b074-cbb912a386b6)

Attempted: haskell.packages.ghc841.deriving-compat

Partial log (click to expand)
```
Preprocessing test suite 'spec' for deriving-compat-0.4.1..
installing
Installing library in /nix/store/c9d13bbhh6kn8hjx9yk8pshbb243mmpv-deriving-compat-0.4.1/lib/ghc-8.4.1/deriving-compat-0.4.1
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9d13bbhh6kn8hjx9yk8pshbb243mmpv-deriving-compat-0.4.1/lib
patching script interpreter paths in /nix/store/c9d13bbhh6kn8hjx9yk8pshbb243mmpv-deriving-compat-0.4.1
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/wspfc4iph5vgyasbqs1ss3kjslcn0jr0-deriving-compat-0.4.1-doc
/nix/store/c9d13bbhh6kn8hjx9yk8pshbb243mmpv-deriving-compat-0.4.1
```
