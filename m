From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: use standardized equivalent for canonicalize_file_name
Date: Mon, 09 Jul 2018 20:50:04 +0000
Message-ID: <43267.c403615839@nixpkgs.nixlore.dev>
In-Reply-To: <43267@nixpkgs.nixlore.dev>
References: <43267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43267#issuecomment-403615839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43267&attempt_id=4deb409b-f422-4dd0-9de7-8abb9ffb5193)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/ii569wzw2f9ixybqf7fn4y8m9qiqv44z-pciutils-3.6.0/lib/libpci.so.3.6.0
shrinking /nix/store/ii569wzw2f9ixybqf7fn4y8m9qiqv44z-pciutils-3.6.0/sbin/setpci
shrinking /nix/store/ii569wzw2f9ixybqf7fn4y8m9qiqv44z-pciutils-3.6.0/sbin/lspci
gzipping man pages under /nix/store/ii569wzw2f9ixybqf7fn4y8m9qiqv44z-pciutils-3.6.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ii569wzw2f9ixybqf7fn4y8m9qiqv44z-pciutils-3.6.0/lib  /nix/store/ii569wzw2f9ixybqf7fn4y8m9qiqv44z-pciutils-3.6.0/sbin
patching script interpreter paths in /nix/store/ii569wzw2f9ixybqf7fn4y8m9qiqv44z-pciutils-3.6.0
checking for references to /build in /nix/store/ii569wzw2f9ixybqf7fn4y8m9qiqv44z-pciutils-3.6.0...
moving /nix/store/ii569wzw2f9ixybqf7fn4y8m9qiqv44z-pciutils-3.6.0/sbin/* to /nix/store/ii569wzw2f9ixybqf7fn4y8m9qiqv44z-pciutils-3.6.0/bin
/nix/store/ii569wzw2f9ixybqf7fn4y8m9qiqv44z-pciutils-3.6.0
```
