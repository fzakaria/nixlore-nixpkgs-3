From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatemixer: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 07:14:53 +0000
Message-ID: <43192.c403267959@nixpkgs.nixlore.dev>
In-Reply-To: <43192@nixpkgs.nixlore.dev>
References: <43192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43192#issuecomment-403267959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43192&attempt_id=a2f679c1-b432-4d82-a16f-a45c3106d174)

Attempted: mate.libmatemixer

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/rf6swqf4zz4aqbis00vmga92jz30lnqz-libmatemixer-1.21.0/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/rf6swqf4zz4aqbis00vmga92jz30lnqz-libmatemixer-1.21.0
shrinking /nix/store/rf6swqf4zz4aqbis00vmga92jz30lnqz-libmatemixer-1.21.0/lib/libmatemixer/libmatemixer-alsa.so
shrinking /nix/store/rf6swqf4zz4aqbis00vmga92jz30lnqz-libmatemixer-1.21.0/lib/libmatemixer/libmatemixer-null.so
shrinking /nix/store/rf6swqf4zz4aqbis00vmga92jz30lnqz-libmatemixer-1.21.0/lib/libmatemixer/libmatemixer-pulse.so
shrinking /nix/store/rf6swqf4zz4aqbis00vmga92jz30lnqz-libmatemixer-1.21.0/lib/libmatemixer.so.0.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rf6swqf4zz4aqbis00vmga92jz30lnqz-libmatemixer-1.21.0/lib
patching script interpreter paths in /nix/store/rf6swqf4zz4aqbis00vmga92jz30lnqz-libmatemixer-1.21.0
checking for references to /build in /nix/store/rf6swqf4zz4aqbis00vmga92jz30lnqz-libmatemixer-1.21.0...
```
