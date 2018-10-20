From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stern: 1.8.0 -> 1.10.0
Date: Sat, 20 Oct 2018 20:02:22 +0000
Message-ID: <48759.c431613724@nixpkgs.nixlore.dev>
In-Reply-To: <48759@nixpkgs.nixlore.dev>
References: <48759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48759#issuecomment-431613724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48759&attempt_id=0f8ed635-fb09-46dc-b517-74a133fa7dbc)

Attempted: stern

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/30xxyp2nm5idpmmq0rwh3p64452r37r3-stern-1.10.0-bin
shrinking /nix/store/30xxyp2nm5idpmmq0rwh3p64452r37r3-stern-1.10.0-bin/bin/stern
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/30xxyp2nm5idpmmq0rwh3p64452r37r3-stern-1.10.0-bin/bin
patching script interpreter paths in /nix/store/30xxyp2nm5idpmmq0rwh3p64452r37r3-stern-1.10.0-bin
checking for references to /build in /nix/store/30xxyp2nm5idpmmq0rwh3p64452r37r3-stern-1.10.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/30xxyp2nm5idpmmq0rwh3p64452r37r3-stern-1.10.0-bin
```
