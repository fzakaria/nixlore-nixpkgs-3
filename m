From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: 1.3.1 -> 1.3.2
Date: Fri, 11 May 2018 15:43:02 +0000
Message-ID: <40361.c388402304@nixpkgs.nixlore.dev>
In-Reply-To: <40361@nixpkgs.nixlore.dev>
References: <40361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40361#issuecomment-388402304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40361&attempt_id=f49cf589-94c7-4da8-b9a3-eda2e584b7d1)

Attempted: dunst

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4k57iy1axxzvp2ssyniidz08r9xwr5nq-dunst-1.3.2/lib  /nix/store/4k57iy1axxzvp2ssyniidz08r9xwr5nq-dunst-1.3.2/bin
patching script interpreter paths in /nix/store/4k57iy1axxzvp2ssyniidz08r9xwr5nq-dunst-1.3.2
checking for references to /build in /nix/store/4k57iy1axxzvp2ssyniidz08r9xwr5nq-dunst-1.3.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/zaj82l5mbk4mf97jzyqrqffjrxv38dh2-dunst-1.3.2-man
gzipping man pages under /nix/store/zaj82l5mbk4mf97jzyqrqffjrxv38dh2-dunst-1.3.2-man/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zaj82l5mbk4mf97jzyqrqffjrxv38dh2-dunst-1.3.2-man
checking for references to /build in /nix/store/zaj82l5mbk4mf97jzyqrqffjrxv38dh2-dunst-1.3.2-man...
/nix/store/4k57iy1axxzvp2ssyniidz08r9xwr5nq-dunst-1.3.2
```
