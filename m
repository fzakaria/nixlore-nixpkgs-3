From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-personalization-gui: port to qt5
Date: Fri, 04 May 2018 21:24:58 +0000
Message-ID: <39987.c386739264@nixpkgs.nixlore.dev>
In-Reply-To: <39987@nixpkgs.nixlore.dev>
References: <39987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39987#issuecomment-386739264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39987&attempt_id=cf343348-6852-45fc-adf1-f348f4d70cb2)

Attempted: yubikey-personalization-gui

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d0mv6b0jx0wkd32xw8g7j0s7kpnlj9n3-yubikey-personalization-gui-3.1.25
shrinking /nix/store/d0mv6b0jx0wkd32xw8g7j0s7kpnlj9n3-yubikey-personalization-gui-3.1.25/bin/yubikey-personalization-gui
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d0mv6b0jx0wkd32xw8g7j0s7kpnlj9n3-yubikey-personalization-gui-3.1.25/bin
patching script interpreter paths in /nix/store/d0mv6b0jx0wkd32xw8g7j0s7kpnlj9n3-yubikey-personalization-gui-3.1.25
checking for references to /build in /nix/store/d0mv6b0jx0wkd32xw8g7j0s7kpnlj9n3-yubikey-personalization-gui-3.1.25...
postPatchMkspecs
postPatchMkspecs
/nix/store/d0mv6b0jx0wkd32xw8g7j0s7kpnlj9n3-yubikey-personalization-gui-3.1.25
```
