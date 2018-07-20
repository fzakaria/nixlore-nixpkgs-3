From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql updates: 10.4, 9.6.9, 9.5.13, 9.4.18, 9.3.23, CVE-2018-1115
Date: Fri, 20 Jul 2018 15:38:47 +0000
Message-ID: <43855.c406638816@nixpkgs.nixlore.dev>
In-Reply-To: <43855@nixpkgs.nixlore.dev>
References: <43855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43855#issuecomment-406638816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43855&attempt_id=9c165dc5-1f46-4329-b54c-7f43425fce8d)

Attempted: postgresql93, postgresql94, postgresql95, postgresql96, postgresql100

Partial log (click to expand)
```
checking for references to /build in /nix/store/s4xpmf7n79q4rh9b0lx68gx89269vxc0-postgresql-9.6.9-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/pgyjb3zh0w7nqw7lhvj48n4dhx7qrick-postgresql-9.6.9-doc
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pgyjb3zh0w7nqw7lhvj48n4dhx7qrick-postgresql-9.6.9-doc
checking for references to /build in /nix/store/pgyjb3zh0w7nqw7lhvj48n4dhx7qrick-postgresql-9.6.9-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/dvzdai7ra09qzja44p3hgf19ypph4vhm-postgresql-9.6.9-man
gzipping man pages under /nix/store/dvzdai7ra09qzja44p3hgf19ypph4vhm-postgresql-9.6.9-man/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dvzdai7ra09qzja44p3hgf19ypph4vhm-postgresql-9.6.9-man
checking for references to /build in /nix/store/dvzdai7ra09qzja44p3hgf19ypph4vhm-postgresql-9.6.9-man...
```
