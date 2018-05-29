From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] remove some format hardenings
Date: Tue, 29 May 2018 04:40:46 +0000
Message-ID: <41192.c392650932@nixpkgs.nixlore.dev>
In-Reply-To: <41192@nixpkgs.nixlore.dev>
References: <41192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41192#issuecomment-392650932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41192&attempt_id=c885e9a3-f3d7-4feb-b7b4-379c31998a3d)

Attempted: haskell.compiler.ghc802

Partial log (click to expand)
```
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vnzhm68hg3minr68ckcflndhfiphkgsd-ghc-8.0.2-man
checking for references to /build in /nix/store/vnzhm68hg3minr68ckcflndhfiphkgsd-ghc-8.0.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/m7wrj3pfgjxnw62pq924ba8jwasdbxm6-ghc-8.0.2-doc
/nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m7wrj3pfgjxnw62pq924ba8jwasdbxm6-ghc-8.0.2-doc
/nix/store/m7wrj3pfgjxnw62pq924ba8jwasdbxm6-ghc-8.0.2-doc/share/doc/ghc/html/libraries/gen_contents_index: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/m7wrj3pfgjxnw62pq924ba8jwasdbxm6-ghc-8.0.2-doc...
/nix/store/f7jhkc1frnqb37l7h3gi51y4vc8qnwry-ghc-8.0.2
```
