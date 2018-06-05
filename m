From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thermald: 1.7.1 -> 1.7.2
Date: Tue, 05 Jun 2018 23:04:54 +0000
Message-ID: <41512.c394888052@nixpkgs.nixlore.dev>
In-Reply-To: <41512@nixpkgs.nixlore.dev>
References: <41512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41512#issuecomment-394888052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41512&attempt_id=92ac0c4f-cbc2-46e8-9820-ea3a47625a21)

Attempted: thermald

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nbpmvairfm9zrzjijmwhr30bzmp2653h-thermald-1.7.2
shrinking /nix/store/nbpmvairfm9zrzjijmwhr30bzmp2653h-thermald-1.7.2/sbin/thermald
gzipping man pages under /nix/store/nbpmvairfm9zrzjijmwhr30bzmp2653h-thermald-1.7.2/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nbpmvairfm9zrzjijmwhr30bzmp2653h-thermald-1.7.2/sbin
patching script interpreter paths in /nix/store/nbpmvairfm9zrzjijmwhr30bzmp2653h-thermald-1.7.2
checking for references to /build in /nix/store/nbpmvairfm9zrzjijmwhr30bzmp2653h-thermald-1.7.2...
moving /nix/store/nbpmvairfm9zrzjijmwhr30bzmp2653h-thermald-1.7.2/sbin/* to /nix/store/nbpmvairfm9zrzjijmwhr30bzmp2653h-thermald-1.7.2/bin
/nix/store/nbpmvairfm9zrzjijmwhr30bzmp2653h-thermald-1.7.2
```
