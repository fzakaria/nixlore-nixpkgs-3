From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid using aliases, disallow aliases in release
Date: Thu, 19 Jul 2018 02:28:50 +0000
Message-ID: <43692.c406134635@nixpkgs.nixlore.dev>
In-Reply-To: <43692@nixpkgs.nixlore.dev>
References: <43692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43692#issuecomment-406134635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43692&attempt_id=eb2f0d20-90f0-4af2-9daa-d2ee6aef9aaa)

Attempted: nixnote2, flacon, dmraid, lollypop-portal

The following builds were skipped because they don't evaluate on aarch64-linux: texstudio

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xvhbs7rqajgalyv0kb5rkb4cbm9jckva-lollypop-portal
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvhbs7rqajgalyv0kb5rkb4cbm9jckva-lollypop-portal/libexec
patching script interpreter paths in /nix/store/xvhbs7rqajgalyv0kb5rkb4cbm9jckva-lollypop-portal
/nix/store/xvhbs7rqajgalyv0kb5rkb4cbm9jckva-lollypop-portal/libexec/.lollypop-portal-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dn3lkiwcd63r26cq9k5v3vpimn5dw8sl-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/xvhbs7rqajgalyv0kb5rkb4cbm9jckva-lollypop-portal...
/nix/store/yz72j5i4nag6zphqkdxrqpny4hygd9d1-nixnote2-2.0.2
/nix/store/bvfpa2sq2zmhf4g5n7kp8d2q48pwnmy7-flacon-4.1.0
/nix/store/iyrjrvllzhf2kk4fm6ymwad98mfbgsy3-dmraid-1.0.0.rc16
/nix/store/xvhbs7rqajgalyv0kb5rkb4cbm9jckva-lollypop-portal
```
