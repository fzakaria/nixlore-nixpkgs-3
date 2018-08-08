From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 2.7.4 -> 2.8.0
Date: Wed, 08 Aug 2018 21:04:48 +0000
Message-ID: <44760.c411551897@nixpkgs.nixlore.dev>
In-Reply-To: <44760@nixpkgs.nixlore.dev>
References: <44760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44760#issuecomment-411551897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44760&attempt_id=c130c067-7a8d-4757-9cad-bb5f78bba14c)

Attempted: libressl

Partial log (click to expand)
```
gzipping man pages under /nix/store/kbzixqi3gi53c0gh8wgb1733y1f0d2h2-libressl-2.8.0-man/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kbzixqi3gi53c0gh8wgb1733y1f0d2h2-libressl-2.8.0-man
checking for references to /build in /nix/store/kbzixqi3gi53c0gh8wgb1733y1f0d2h2-libressl-2.8.0-man...
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
Moving /nix/store/nw40m14v3bia4dxllcy7sjblpnqklkly-libressl-2.8.0-bin/bin/nc to /nix/store/y91mj7r3cm3a009bdd8bsqyn0kphbzzy-libressl-2.8.0-nc/bin/nc
rmdir: failed to remove '/nix/store/nw40m14v3bia4dxllcy7sjblpnqklkly-libressl-2.8.0-bin/bin': Directory not empty
Moving /nix/store/kbzixqi3gi53c0gh8wgb1733y1f0d2h2-libressl-2.8.0-man/share/man/man1/nc.1.gz to /nix/store/y91mj7r3cm3a009bdd8bsqyn0kphbzzy-libressl-2.8.0-nc/share/man/man1/nc.1.gz
rmdir: failed to remove '/nix/store/kbzixqi3gi53c0gh8wgb1733y1f0d2h2-libressl-2.8.0-man/share/man/man1': Directory not empty
/nix/store/nw40m14v3bia4dxllcy7sjblpnqklkly-libressl-2.8.0-bin
```
