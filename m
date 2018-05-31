From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherape: 0.9.13 -> 0.9.17
Date: Thu, 31 May 2018 21:18:24 +0000
Message-ID: <41332.c393683836@nixpkgs.nixlore.dev>
In-Reply-To: <41332@nixpkgs.nixlore.dev>
References: <41332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41332#issuecomment-393683836
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41332&attempt_id=189149e1-1251-4620-b55a-4a1dc7ff47ce)

Attempted: etherape

Partial log (click to expand)
```
make[1]: Leaving directory '/build/etherape-0.9.17'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dfa6sbpxyna2bwkhhbbdslykaib0m6wj-etherape-0.9.17
shrinking /nix/store/dfa6sbpxyna2bwkhhbbdslykaib0m6wj-etherape-0.9.17/bin/etherape
gzipping man pages under /nix/store/dfa6sbpxyna2bwkhhbbdslykaib0m6wj-etherape-0.9.17/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfa6sbpxyna2bwkhhbbdslykaib0m6wj-etherape-0.9.17/bin
patching script interpreter paths in /nix/store/dfa6sbpxyna2bwkhhbbdslykaib0m6wj-etherape-0.9.17
checking for references to /build in /nix/store/dfa6sbpxyna2bwkhhbbdslykaib0m6wj-etherape-0.9.17...
```
