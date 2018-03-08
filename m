From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squishyball: fix w/new ncurses
Date: Thu, 08 Mar 2018 00:26:57 +0000
Message-ID: <36464.c371334424@nixpkgs.nixlore.dev>
In-Reply-To: <36464@nixpkgs.nixlore.dev>
References: <36464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36464#issuecomment-371334424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36464&attempt_id=7c40236d-3691-4bf2-964e-d6a02de7b3ce)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/squishyball-r19580'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jlf50ijqsz09wkwpjyf364wsd3kxiw7k-squishyball-19580
shrinking /nix/store/jlf50ijqsz09wkwpjyf364wsd3kxiw7k-squishyball-19580/bin/squishyball
gzipping man pages under /nix/store/jlf50ijqsz09wkwpjyf364wsd3kxiw7k-squishyball-19580/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jlf50ijqsz09wkwpjyf364wsd3kxiw7k-squishyball-19580/bin
patching script interpreter paths in /nix/store/jlf50ijqsz09wkwpjyf364wsd3kxiw7k-squishyball-19580
checking for references to /build in /nix/store/jlf50ijqsz09wkwpjyf364wsd3kxiw7k-squishyball-19580...
/nix/store/jlf50ijqsz09wkwpjyf364wsd3kxiw7k-squishyball-19580
```
