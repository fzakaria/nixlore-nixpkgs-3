From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql updates: 10.4, 9.6.9, 9.5.13, 9.4.18, 9.3.23, CVE-2018-1115
Date: Fri, 20 Jul 2018 15:59:54 +0000
Message-ID: <43855.c406645021@nixpkgs.nixlore.dev>
In-Reply-To: <43855@nixpkgs.nixlore.dev>
References: <43855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43855#issuecomment-406645021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43855&attempt_id=ee5b6554-eb0c-4621-8198-50a79622307f)

Attempted: postgresql93, postgresql94, postgresql95, postgresql96, postgresql100

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6nx1p6w6z1a4dvn59x31526kzqqfdd7s-postgresql-9.6.9-man
gzipping man pages under /nix/store/6nx1p6w6z1a4dvn59x31526kzqqfdd7s-postgresql-9.6.9-man/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6nx1p6w6z1a4dvn59x31526kzqqfdd7s-postgresql-9.6.9-man
checking for references to /build in /nix/store/6nx1p6w6z1a4dvn59x31526kzqqfdd7s-postgresql-9.6.9-man...
/nix/store/1c2xp8pyl3w15zbvk38il61yb7bd3jm1-postgresql-9.3.23
/nix/store/pfw9vpw85j9bcdxpmzxfd5w7ykcckc2r-postgresql-9.4.18
/nix/store/xhnmbhcq2jgq99xnw80ivjqmhinamq5i-postgresql-9.5.13
/nix/store/ai71136n2443hl29blvfvsz4yqvdlbx2-postgresql-9.6.9
/nix/store/684gqk3hy81f344ch8si5ln0s0rkilwk-postgresql-10.4
```
