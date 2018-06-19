From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatemixer: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 15:41:20 +0000
Message-ID: <42244.c398445759@nixpkgs.nixlore.dev>
In-Reply-To: <42244@nixpkgs.nixlore.dev>
References: <42244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42244#issuecomment-398445759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42244&attempt_id=fb302df7-33d9-49f4-90f0-cdb670dbd2bc)

Attempted: mate.libmatemixer

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/11ay5byrlalp3z70d2nn3byf9i99m12p-libmatemixer-1.20.1/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/11ay5byrlalp3z70d2nn3byf9i99m12p-libmatemixer-1.20.1
shrinking /nix/store/11ay5byrlalp3z70d2nn3byf9i99m12p-libmatemixer-1.20.1/lib/libmatemixer.so.0.0.0
shrinking /nix/store/11ay5byrlalp3z70d2nn3byf9i99m12p-libmatemixer-1.20.1/lib/libmatemixer/libmatemixer-null.so
shrinking /nix/store/11ay5byrlalp3z70d2nn3byf9i99m12p-libmatemixer-1.20.1/lib/libmatemixer/libmatemixer-pulse.so
shrinking /nix/store/11ay5byrlalp3z70d2nn3byf9i99m12p-libmatemixer-1.20.1/lib/libmatemixer/libmatemixer-alsa.so
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/11ay5byrlalp3z70d2nn3byf9i99m12p-libmatemixer-1.20.1/lib
patching script interpreter paths in /nix/store/11ay5byrlalp3z70d2nn3byf9i99m12p-libmatemixer-1.20.1
checking for references to /build in /nix/store/11ay5byrlalp3z70d2nn3byf9i99m12p-libmatemixer-1.20.1...
```
