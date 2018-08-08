From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsyncd: 2.2.2 -> 2.2.3
Date: Wed, 08 Aug 2018 22:05:46 +0000
Message-ID: <44770.c411568225@nixpkgs.nixlore.dev>
In-Reply-To: <44770@nixpkgs.nixlore.dev>
References: <44770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44770#issuecomment-411568225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44770&attempt_id=61f7b4f3-d71b-4ddc-972c-5c41c2b77853)

Attempted: lsyncd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/68k1zkn0gjmpp99jm1n3z9f555qj0mv8-lsyncd-2.2.3/man to /nix/store/68k1zkn0gjmpp99jm1n3z9f555qj0mv8-lsyncd-2.2.3/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/68k1zkn0gjmpp99jm1n3z9f555qj0mv8-lsyncd-2.2.3
shrinking /nix/store/68k1zkn0gjmpp99jm1n3z9f555qj0mv8-lsyncd-2.2.3/bin/lsyncd
gzipping man pages under /nix/store/68k1zkn0gjmpp99jm1n3z9f555qj0mv8-lsyncd-2.2.3/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/68k1zkn0gjmpp99jm1n3z9f555qj0mv8-lsyncd-2.2.3/bin
patching script interpreter paths in /nix/store/68k1zkn0gjmpp99jm1n3z9f555qj0mv8-lsyncd-2.2.3
checking for references to /build in /nix/store/68k1zkn0gjmpp99jm1n3z9f555qj0mv8-lsyncd-2.2.3...
/nix/store/68k1zkn0gjmpp99jm1n3z9f555qj0mv8-lsyncd-2.2.3
```
