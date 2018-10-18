From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: init at 11.0
Date: Thu, 18 Oct 2018 14:28:47 +0000
Message-ID: <48664.c431030857@nixpkgs.nixlore.dev>
In-Reply-To: <48664@nixpkgs.nixlore.dev>
References: <48664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48664#issuecomment-431030857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48664&attempt_id=2481491c-fb1a-4d0e-8797-9f0f1220ace4)

Attempted: postgresql10, postgresql11

Partial log (click to expand)
```
checking for references to /build in /nix/store/nc8l8kjvxq3q77spggfgcbk4lkikjxgv-postgresql-11.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/sahd7232kmsccd2mfhv40vgblqym3q8h-postgresql-11.0-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sahd7232kmsccd2mfhv40vgblqym3q8h-postgresql-11.0-doc
checking for references to /build in /nix/store/sahd7232kmsccd2mfhv40vgblqym3q8h-postgresql-11.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/igmrz2109kl7pna2k5f985147skvf48h-postgresql-11.0-man
gzipping man pages under /nix/store/igmrz2109kl7pna2k5f985147skvf48h-postgresql-11.0-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/igmrz2109kl7pna2k5f985147skvf48h-postgresql-11.0-man
checking for references to /build in /nix/store/igmrz2109kl7pna2k5f985147skvf48h-postgresql-11.0-man...
```
