From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.igraph: fix Darwin build
Date: Wed, 20 Jun 2018 17:49:17 +0000
Message-ID: <42290.c398838713@nixpkgs.nixlore.dev>
In-Reply-To: <42290@nixpkgs.nixlore.dev>
References: <42290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42290#issuecomment-398838713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42290&attempt_id=22e2adb0-f43b-4c11-8408-9c2b4204b84e)

Attempted: rPackages.igraph

Partial log (click to expand)
```
** building package indices
** testing if installed package can be loaded
* DONE (igraph)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fiaqq2hyha39w50dmrjqmayqiwnwd6rp-r-igraph-1.2.1
shrinking /nix/store/fiaqq2hyha39w50dmrjqmayqiwnwd6rp-r-igraph-1.2.1/library/igraph/libs/igraph.so
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fiaqq2hyha39w50dmrjqmayqiwnwd6rp-r-igraph-1.2.1
checking for references to /build in /nix/store/fiaqq2hyha39w50dmrjqmayqiwnwd6rp-r-igraph-1.2.1...
/nix/store/fiaqq2hyha39w50dmrjqmayqiwnwd6rp-r-igraph-1.2.1
```
