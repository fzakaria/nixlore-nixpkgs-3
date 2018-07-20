From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql updates: 10.4, 9.6.9, 9.5.13, 9.4.18, 9.3.23, CVE-2018-1115
Date: Fri, 20 Jul 2018 15:47:51 +0000
Message-ID: <43855.c406641389@nixpkgs.nixlore.dev>
In-Reply-To: <43855@nixpkgs.nixlore.dev>
References: <43855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43855#issuecomment-406641389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43855&attempt_id=1f05b5f1-7564-484a-aefc-c67044bf841a)

Attempted: postgresql100, postgresql93, postgresql94, postgresql95, postgresql96

Partial log (click to expand)
```
checking for references to /build in /nix/store/maa9qxg7vw139dk7z7h4xpbl39vmsznp-postgresql-9.6.9-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/i199vh052sd8fwlwxcxmds7gq6mdms6z-postgresql-9.6.9-doc
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i199vh052sd8fwlwxcxmds7gq6mdms6z-postgresql-9.6.9-doc
checking for references to /build in /nix/store/i199vh052sd8fwlwxcxmds7gq6mdms6z-postgresql-9.6.9-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/6nx1p6w6z1a4dvn59x31526kzqqfdd7s-postgresql-9.6.9-man
gzipping man pages under /nix/store/6nx1p6w6z1a4dvn59x31526kzqqfdd7s-postgresql-9.6.9-man/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6nx1p6w6z1a4dvn59x31526kzqqfdd7s-postgresql-9.6.9-man
checking for references to /build in /nix/store/6nx1p6w6z1a4dvn59x31526kzqqfdd7s-postgresql-9.6.9-man...
```
