From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwipe: init at 0.24
Date: Mon, 11 Jun 2018 06:51:19 +0000
Message-ID: <41664.c396139823@nixpkgs.nixlore.dev>
In-Reply-To: <41664@nixpkgs.nixlore.dev>
References: <41664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41664#issuecomment-396139823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41664&attempt_id=dc05ced8-9c08-4fee-abfd-638ae0dba31b)

Attempted: nwipe

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iylg1iz4q3yyh4j84gfm3irlhp4q21q6-nwipe-0.24
shrinking /nix/store/iylg1iz4q3yyh4j84gfm3irlhp4q21q6-nwipe-0.24/bin/nwipe
gzipping man pages under /nix/store/iylg1iz4q3yyh4j84gfm3irlhp4q21q6-nwipe-0.24/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iylg1iz4q3yyh4j84gfm3irlhp4q21q6-nwipe-0.24/bin
patching script interpreter paths in /nix/store/iylg1iz4q3yyh4j84gfm3irlhp4q21q6-nwipe-0.24
checking for references to /build in /nix/store/iylg1iz4q3yyh4j84gfm3irlhp4q21q6-nwipe-0.24...
/nix/store/iylg1iz4q3yyh4j84gfm3irlhp4q21q6-nwipe-0.24
```
