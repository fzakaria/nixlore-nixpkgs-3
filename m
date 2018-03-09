From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rename: fix build
Date: Fri, 09 Mar 2018 18:28:08 +0000
Message-ID: <36676.c371903535@nixpkgs.nixlore.dev>
In-Reply-To: <36676@nixpkgs.nixlore.dev>
References: <36676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36676#issuecomment-371903535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36676&attempt_id=49ad8bd0-e164-4e74-8791-34ff27c0d655)

Partial log (click to expand)
```
Installing /nix/store/22i995nm006iyqbp3kkqkid4azhvp6n5-perl-rename-1.9/share/man/man1/rename.1
Installing /nix/store/22i995nm006iyqbp3kkqkid4azhvp6n5-perl-rename-1.9/bin/rename
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/22i995nm006iyqbp3kkqkid4azhvp6n5-perl-rename-1.9
gzipping man pages under /nix/store/22i995nm006iyqbp3kkqkid4azhvp6n5-perl-rename-1.9/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/22i995nm006iyqbp3kkqkid4azhvp6n5-perl-rename-1.9/lib  /nix/store/22i995nm006iyqbp3kkqkid4azhvp6n5-perl-rename-1.9/bin
patching script interpreter paths in /nix/store/22i995nm006iyqbp3kkqkid4azhvp6n5-perl-rename-1.9
checking for references to /build in /nix/store/22i995nm006iyqbp3kkqkid4azhvp6n5-perl-rename-1.9...
/nix/store/22i995nm006iyqbp3kkqkid4azhvp6n5-perl-rename-1.9
```
