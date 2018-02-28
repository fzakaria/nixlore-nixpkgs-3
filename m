From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagemon: 0.01.10 -> 0.01.12
Date: Wed, 28 Feb 2018 10:11:08 +0000
Message-ID: <35947.c369191307@nixpkgs.nixlore.dev>
In-Reply-To: <35947@nixpkgs.nixlore.dev>
References: <35947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35947#issuecomment-369191307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35947&attempt_id=da7d44af-423f-461e-b477-52327c602779)

Partial log (click to expand)
```
cp pagemon.8.gz /nix/store/mdbwxhby66v3z6pmqwfk0s175w5h38fd-pagemon-0.01.12/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mdbwxhby66v3z6pmqwfk0s175w5h38fd-pagemon-0.01.12
shrinking /nix/store/mdbwxhby66v3z6pmqwfk0s175w5h38fd-pagemon-0.01.12/bin/pagemon
gzipping man pages under /nix/store/mdbwxhby66v3z6pmqwfk0s175w5h38fd-pagemon-0.01.12/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mdbwxhby66v3z6pmqwfk0s175w5h38fd-pagemon-0.01.12/bin
patching script interpreter paths in /nix/store/mdbwxhby66v3z6pmqwfk0s175w5h38fd-pagemon-0.01.12
checking for references to /build in /nix/store/mdbwxhby66v3z6pmqwfk0s175w5h38fd-pagemon-0.01.12...
/nix/store/mdbwxhby66v3z6pmqwfk0s175w5h38fd-pagemon-0.01.12
```
