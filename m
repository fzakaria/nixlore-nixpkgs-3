From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: init at 11.0
Date: Sun, 21 Oct 2018 15:22:13 +0000
Message-ID: <48664.c431677689@nixpkgs.nixlore.dev>
In-Reply-To: <48664@nixpkgs.nixlore.dev>
References: <48664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48664#issuecomment-431677689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48664&attempt_id=57815096-965b-4b25-afb0-4b40355aaf73)

Attempted: postgresql10, postgresql11

Partial log (click to expand)
```
checking for references to /build in /nix/store/ynh18bkcpfnngvz3n19zmx6bchkgp3ra-postgresql-11.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/1ghrvl1f8njj8dkidgq70zd35lh3gkc2-postgresql-11.0-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1ghrvl1f8njj8dkidgq70zd35lh3gkc2-postgresql-11.0-doc
checking for references to /build in /nix/store/1ghrvl1f8njj8dkidgq70zd35lh3gkc2-postgresql-11.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/6sw3ip5vz2dsp0nx80f71rzkn642n65w-postgresql-11.0-man
gzipping man pages under /nix/store/6sw3ip5vz2dsp0nx80f71rzkn642n65w-postgresql-11.0-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6sw3ip5vz2dsp0nx80f71rzkn642n65w-postgresql-11.0-man
checking for references to /build in /nix/store/6sw3ip5vz2dsp0nx80f71rzkn642n65w-postgresql-11.0-man...
```
