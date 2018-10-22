From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 2.12.0 -> 2.13.1
Date: Mon, 22 Oct 2018 20:14:45 +0000
Message-ID: <48550.c431966918@nixpkgs.nixlore.dev>
In-Reply-To: <48550@nixpkgs.nixlore.dev>
References: <48550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48550#issuecomment-431966918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48550&attempt_id=8708cd83-14d3-4088-b931-e2d470b832bc)

Attempted: systemd, apparmor-parser

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8gkx0yry9lh6k37w3aplav2v786rgfak-systemd-239-man
checking for references to /build in /nix/store/8gkx0yry9lh6k37w3aplav2v786rgfak-systemd-239-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/7abiwawqbylhj6qzy7i1bad8ncp05304-systemd-239-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7abiwawqbylhj6qzy7i1bad8ncp05304-systemd-239-dev/lib
patching script interpreter paths in /nix/store/7abiwawqbylhj6qzy7i1bad8ncp05304-systemd-239-dev
checking for references to /build in /nix/store/7abiwawqbylhj6qzy7i1bad8ncp05304-systemd-239-dev...
/nix/store/1c27hxdiwj2g77xd11mfk17izcnm9kz6-systemd-239
/nix/store/iphigq93yjsxvzx7bvljjddvc3rvxhwi-apparmor-parser-2.13.1
```
