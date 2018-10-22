From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocode: 2018-07-27 -> 2018-10-22
Date: Mon, 22 Oct 2018 20:19:18 +0000
Message-ID: <48832.c431968654@nixpkgs.nixlore.dev>
In-Reply-To: <48832@nixpkgs.nixlore.dev>
References: <48832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48832#issuecomment-431968654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48832&attempt_id=89ae68e7-9517-4a58-b45c-73318b4f85ce)

Attempted: gocode

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i8yw4niz54ca8n0fsjk1jwx531wp0409-gocode-unstable-2018-10-22-bin
shrinking /nix/store/i8yw4niz54ca8n0fsjk1jwx531wp0409-gocode-unstable-2018-10-22-bin/bin/gocode
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8yw4niz54ca8n0fsjk1jwx531wp0409-gocode-unstable-2018-10-22-bin/bin
patching script interpreter paths in /nix/store/i8yw4niz54ca8n0fsjk1jwx531wp0409-gocode-unstable-2018-10-22-bin
checking for references to /build in /nix/store/i8yw4niz54ca8n0fsjk1jwx531wp0409-gocode-unstable-2018-10-22-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/i8yw4niz54ca8n0fsjk1jwx531wp0409-gocode-unstable-2018-10-22-bin
```
