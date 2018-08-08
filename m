From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.92 -> 2.4.93
Date: Wed, 08 Aug 2018 20:54:30 +0000
Message-ID: <44759.c411548934@nixpkgs.nixlore.dev>
In-Reply-To: <44759@nixpkgs.nixlore.dev>
References: <44759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44759#issuecomment-411548934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44759&attempt_id=0ede38a2-f42c-4d2d-b3ef-7b395a5fd60b)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/sszwqigzapxdan3nbgbjb6nka8bxxqma-libdrm-2.4.93-bin/bin/vbltest
shrinking /nix/store/sszwqigzapxdan3nbgbjb6nka8bxxqma-libdrm-2.4.93-bin/bin/drmdevice
shrinking /nix/store/sszwqigzapxdan3nbgbjb6nka8bxxqma-libdrm-2.4.93-bin/bin/proptest
shrinking /nix/store/sszwqigzapxdan3nbgbjb6nka8bxxqma-libdrm-2.4.93-bin/bin/kms-steal-crtc
shrinking /nix/store/sszwqigzapxdan3nbgbjb6nka8bxxqma-libdrm-2.4.93-bin/bin/modeprint
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sszwqigzapxdan3nbgbjb6nka8bxxqma-libdrm-2.4.93-bin/bin
patching script interpreter paths in /nix/store/sszwqigzapxdan3nbgbjb6nka8bxxqma-libdrm-2.4.93-bin
checking for references to /build in /nix/store/sszwqigzapxdan3nbgbjb6nka8bxxqma-libdrm-2.4.93-bin...
/nix/store/mfzpn4ngzmvsclqnifsb58yidshxg91p-libdrm-2.4.93
```
