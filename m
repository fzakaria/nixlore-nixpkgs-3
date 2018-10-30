From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: init at 11.0
Date: Tue, 30 Oct 2018 13:10:25 +0000
Message-ID: <48664.c434294397@nixpkgs.nixlore.dev>
In-Reply-To: <48664@nixpkgs.nixlore.dev>
References: <48664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48664#issuecomment-434294397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48664&attempt_id=ce4422e0-92c7-4733-a45a-9a9f9f6e9e63)

Attempted: postgresql_11

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1ghrvl1f8njj8dkidgq70zd35lh3gkc2-postgresql-11.0-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1ghrvl1f8njj8dkidgq70zd35lh3gkc2-postgresql-11.0-doc
checking for references to /build in /nix/store/1ghrvl1f8njj8dkidgq70zd35lh3gkc2-postgresql-11.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/6sw3ip5vz2dsp0nx80f71rzkn642n65w-postgresql-11.0-man
gzipping man pages under /nix/store/6sw3ip5vz2dsp0nx80f71rzkn642n65w-postgresql-11.0-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6sw3ip5vz2dsp0nx80f71rzkn642n65w-postgresql-11.0-man
checking for references to /build in /nix/store/6sw3ip5vz2dsp0nx80f71rzkn642n65w-postgresql-11.0-man...
/nix/store/srywfnaaf4vdjw2igb9qawlvh0mfnn8w-postgresql-11.0
```
