From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libzmf: 0.0.1 -> 0.0.2
Date: Tue, 27 Feb 2018 06:28:06 +0000
Message-ID: <35818.c368761610@nixpkgs.nixlore.dev>
In-Reply-To: <35818@nixpkgs.nixlore.dev>
References: <35818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35818#issuecomment-368761610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35818&attempt_id=a54be353-9e94-4fb2-abe1-5f60ae20b3fc)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-libzmf-0.0.2.drv-0/libzmf-0.0.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qq22lnv1qj1qwxmnf1qikf5a76girca4-libzmf-0.0.2
shrinking /nix/store/qq22lnv1qj1qwxmnf1qikf5a76girca4-libzmf-0.0.2/bin/zmf2svg
shrinking /nix/store/qq22lnv1qj1qwxmnf1qikf5a76girca4-libzmf-0.0.2/bin/zmf2raw
shrinking /nix/store/qq22lnv1qj1qwxmnf1qikf5a76girca4-libzmf-0.0.2/lib/libzmf-0.0.so.0.0.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qq22lnv1qj1qwxmnf1qikf5a76girca4-libzmf-0.0.2/lib  /nix/store/qq22lnv1qj1qwxmnf1qikf5a76girca4-libzmf-0.0.2/bin 
patching script interpreter paths in /nix/store/qq22lnv1qj1qwxmnf1qikf5a76girca4-libzmf-0.0.2
checking for references to /tmp/nix-build-libzmf-0.0.2.drv-0 in /nix/store/qq22lnv1qj1qwxmnf1qikf5a76girca4-libzmf-0.0.2...
```
