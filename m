From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] tree-wide: Add some updateScripts
Date: Sat, 03 Mar 2018 05:33:11 +0000
Message-ID: <36236.c370120757@nixpkgs.nixlore.dev>
In-Reply-To: <36236@nixpkgs.nixlore.dev>
References: <36236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36236#issuecomment-370120757
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36236&attempt_id=45b9d779-60f9-42b1-bc5a-92e6940a0e1d)

Partial log (click to expand)
```
Removing /nix/store/amfbfqi0bixs9s59zzm21zm4smba8s2j-libchamplain-0.12.16/share/gtk-doc
rmdir: failed to remove '/nix/store/amfbfqi0bixs9s59zzm21zm4smba8s2j-libchamplain-0.12.16/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/amfbfqi0bixs9s59zzm21zm4smba8s2j-libchamplain-0.12.16
shrinking /nix/store/amfbfqi0bixs9s59zzm21zm4smba8s2j-libchamplain-0.12.16/lib/libchamplain-gtk-0.12.so.0.10.0
shrinking /nix/store/amfbfqi0bixs9s59zzm21zm4smba8s2j-libchamplain-0.12.16/lib/libchamplain-0.12.so.0.10.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/amfbfqi0bixs9s59zzm21zm4smba8s2j-libchamplain-0.12.16/lib
patching script interpreter paths in /nix/store/amfbfqi0bixs9s59zzm21zm4smba8s2j-libchamplain-0.12.16
checking for references to /build in /nix/store/amfbfqi0bixs9s59zzm21zm4smba8s2j-libchamplain-0.12.16...
/nix/store/amfbfqi0bixs9s59zzm21zm4smba8s2j-libchamplain-0.12.16
```
