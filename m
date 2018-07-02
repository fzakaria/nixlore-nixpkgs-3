From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: export QT_PLUGIN_PATH in shellHook
Date: Mon, 02 Jul 2018 10:11:47 +0000
Message-ID: <42864.c401749104@nixpkgs.nixlore.dev>
In-Reply-To: <42864@nixpkgs.nixlore.dev>
References: <42864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42864#issuecomment-401749104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42864&attempt_id=5877d61c-394b-4bcb-9ad6-fdd6c5bc6025)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/pflpji81p8gdm5x2pa7mzvgiq4scav7x-wireshark-qt-2.6.1/lib/wireshark/extcap/randpktdump
shrinking /nix/store/pflpji81p8gdm5x2pa7mzvgiq4scav7x-wireshark-qt-2.6.1/lib/wireshark/extcap/sshdump
shrinking /nix/store/pflpji81p8gdm5x2pa7mzvgiq4scav7x-wireshark-qt-2.6.1/lib/libwireshark.so.11.0.1
shrinking /nix/store/pflpji81p8gdm5x2pa7mzvgiq4scav7x-wireshark-qt-2.6.1/lib/libwscodecs.so.0.0.0
gzipping man pages under /nix/store/pflpji81p8gdm5x2pa7mzvgiq4scav7x-wireshark-qt-2.6.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pflpji81p8gdm5x2pa7mzvgiq4scav7x-wireshark-qt-2.6.1/lib  /nix/store/pflpji81p8gdm5x2pa7mzvgiq4scav7x-wireshark-qt-2.6.1/bin
patching script interpreter paths in /nix/store/pflpji81p8gdm5x2pa7mzvgiq4scav7x-wireshark-qt-2.6.1
checking for references to /build in /nix/store/pflpji81p8gdm5x2pa7mzvgiq4scav7x-wireshark-qt-2.6.1...
postPatchMkspecs
```
