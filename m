From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 2.7.4 -> 2.8.0
Date: Wed, 08 Aug 2018 21:13:34 +0000
Message-ID: <44760.c411554353@nixpkgs.nixlore.dev>
In-Reply-To: <44760@nixpkgs.nixlore.dev>
References: <44760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44760#issuecomment-411554353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44760&attempt_id=052c4ed4-6774-4e63-9b7c-d65643e9e1ed)

Attempted: libressl

Partial log (click to expand)
```
gzipping man pages under /nix/store/kmmgv1pbb4kxqxjlfyk828ajbxs9d615-libressl-2.8.0-man/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kmmgv1pbb4kxqxjlfyk828ajbxs9d615-libressl-2.8.0-man
checking for references to /build in /nix/store/kmmgv1pbb4kxqxjlfyk828ajbxs9d615-libressl-2.8.0-man...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
Moving /nix/store/p13nil2szc07s00i5vf8c68rjw8dzy4f-libressl-2.8.0-bin/bin/nc to /nix/store/nqwwgmab64hsyl0lyy62mimsywmx6wn4-libressl-2.8.0-nc/bin/nc
rmdir: failed to remove '/nix/store/p13nil2szc07s00i5vf8c68rjw8dzy4f-libressl-2.8.0-bin/bin': Directory not empty
Moving /nix/store/kmmgv1pbb4kxqxjlfyk828ajbxs9d615-libressl-2.8.0-man/share/man/man1/nc.1.gz to /nix/store/nqwwgmab64hsyl0lyy62mimsywmx6wn4-libressl-2.8.0-nc/share/man/man1/nc.1.gz
rmdir: failed to remove '/nix/store/kmmgv1pbb4kxqxjlfyk828ajbxs9d615-libressl-2.8.0-man/share/man/man1': Directory not empty
/nix/store/p13nil2szc07s00i5vf8c68rjw8dzy4f-libressl-2.8.0-bin
```
