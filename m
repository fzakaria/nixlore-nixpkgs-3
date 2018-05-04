From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.git: 1.11.4 -> 1.11.5
Date: Fri, 04 May 2018 13:46:42 +0000
Message-ID: <39961.c386606391@nixpkgs.nixlore.dev>
In-Reply-To: <39961@nixpkgs.nixlore.dev>
References: <39961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39961#issuecomment-386606391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39961&attempt_id=ff909397-3b0e-46e9-8d5e-ccb1266c2300)

Attempted: ocamlPackages.git-unix

Partial log (click to expand)
```
moving /nix/store/0qiskn0dcvl1xjdkf3q157n6jrsnipc4-ocaml4.05.0-git-unix-1.11.5/doc to /nix/store/0qiskn0dcvl1xjdkf3q157n6jrsnipc4-ocaml4.05.0-git-unix-1.11.5/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/0qiskn0dcvl1xjdkf3q157n6jrsnipc4-ocaml4.05.0-git-unix-1.11.5
shrinking /nix/store/0qiskn0dcvl1xjdkf3q157n6jrsnipc4-ocaml4.05.0-git-unix-1.11.5/bin/ogit
shrinking /nix/store/0qiskn0dcvl1xjdkf3q157n6jrsnipc4-ocaml4.05.0-git-unix-1.11.5/lib/ocaml/4.05.0/site-lib/git-unix/git_unix.cmxs
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qiskn0dcvl1xjdkf3q157n6jrsnipc4-ocaml4.05.0-git-unix-1.11.5/lib  /nix/store/0qiskn0dcvl1xjdkf3q157n6jrsnipc4-ocaml4.05.0-git-unix-1.11.5/bin
patching script interpreter paths in /nix/store/0qiskn0dcvl1xjdkf3q157n6jrsnipc4-ocaml4.05.0-git-unix-1.11.5
checking for references to /build in /nix/store/0qiskn0dcvl1xjdkf3q157n6jrsnipc4-ocaml4.05.0-git-unix-1.11.5...
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
/nix/store/0qiskn0dcvl1xjdkf3q157n6jrsnipc4-ocaml4.05.0-git-unix-1.11.5
```
