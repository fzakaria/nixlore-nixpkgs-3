From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update and introduce Godot and godot_headers
Date: Tue, 20 Mar 2018 17:59:11 +0000
Message-ID: <34971.c374697303@nixpkgs.nixlore.dev>
In-Reply-To: <34971@nixpkgs.nixlore.dev>
References: <34971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34971#issuecomment-374697303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34971&attempt_id=8a506469-08c8-42d8-9bc2-1eed2d1e6e23)

Attempted: godot, godot_headers

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/190xsjpb4nzk758dl383538c6xw9ydwp-godot-3.0.2
shrinking /nix/store/190xsjpb4nzk758dl383538c6xw9ydwp-godot-3.0.2/bin/godot
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/190xsjpb4nzk758dl383538c6xw9ydwp-godot-3.0.2/bin
patching script interpreter paths in /nix/store/190xsjpb4nzk758dl383538c6xw9ydwp-godot-3.0.2
checking for references to /tmp/nix-build-godot-3.0.2.drv-0 in /nix/store/190xsjpb4nzk758dl383538c6xw9ydwp-godot-3.0.2...
/nix/store/190xsjpb4nzk758dl383538c6xw9ydwp-godot-3.0.2
/nix/store/hwfl7jr5pw5l4fq76lk8k2nd7z7pjybd-godot_headers
```
