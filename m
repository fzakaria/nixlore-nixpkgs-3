From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwm-settings-manager: init at 2018-10-19
Date: Tue, 23 Oct 2018 12:20:20 +0000
Message-ID: <48873.c432223326@nixpkgs.nixlore.dev>
In-Reply-To: <48873@nixpkgs.nixlore.dev>
References: <48873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48873#issuecomment-432223326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48873&attempt_id=e5330817-b817-49d8-bac4-c623827fcba8)

Attempted: jwm-settings-manager

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a80j3x8gp2g7fym443qn9ag088ys0069-jwm-settings-manager-2018-10-19
shrinking /nix/store/a80j3x8gp2g7fym443qn9ag088ys0069-jwm-settings-manager-2018-10-19/bin/desktop-file-editor
shrinking /nix/store/a80j3x8gp2g7fym443qn9ag088ys0069-jwm-settings-manager-2018-10-19/bin/fltk-mouse
shrinking /nix/store/a80j3x8gp2g7fym443qn9ag088ys0069-jwm-settings-manager-2018-10-19/bin/jwm-settings-manager
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a80j3x8gp2g7fym443qn9ag088ys0069-jwm-settings-manager-2018-10-19/lib  /nix/store/a80j3x8gp2g7fym443qn9ag088ys0069-jwm-settings-manager-2018-10-19/bin
patching script interpreter paths in /nix/store/a80j3x8gp2g7fym443qn9ag088ys0069-jwm-settings-manager-2018-10-19
checking for references to /build in /nix/store/a80j3x8gp2g7fym443qn9ag088ys0069-jwm-settings-manager-2018-10-19...
```
