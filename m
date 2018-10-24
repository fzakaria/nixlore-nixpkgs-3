From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwm-settings-manager: init at 2018-10-19
Date: Wed, 24 Oct 2018 03:02:38 +0000
Message-ID: <48873.c432495455@nixpkgs.nixlore.dev>
In-Reply-To: <48873@nixpkgs.nixlore.dev>
References: <48873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48873#issuecomment-432495455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48873&attempt_id=7e359919-2c51-46d8-88e2-1ffb1311ca14)

Attempted: jwm-settings-manager

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dx4sq7y86zfmwlk34fc7cpk57k9fnrv4-jwm-settings-manager-2018-10-19
shrinking /nix/store/dx4sq7y86zfmwlk34fc7cpk57k9fnrv4-jwm-settings-manager-2018-10-19/bin/desktop-file-editor
shrinking /nix/store/dx4sq7y86zfmwlk34fc7cpk57k9fnrv4-jwm-settings-manager-2018-10-19/bin/fltk-mouse
shrinking /nix/store/dx4sq7y86zfmwlk34fc7cpk57k9fnrv4-jwm-settings-manager-2018-10-19/bin/jwm-settings-manager
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dx4sq7y86zfmwlk34fc7cpk57k9fnrv4-jwm-settings-manager-2018-10-19/lib  /nix/store/dx4sq7y86zfmwlk34fc7cpk57k9fnrv4-jwm-settings-manager-2018-10-19/bin
patching script interpreter paths in /nix/store/dx4sq7y86zfmwlk34fc7cpk57k9fnrv4-jwm-settings-manager-2018-10-19
checking for references to /build in /nix/store/dx4sq7y86zfmwlk34fc7cpk57k9fnrv4-jwm-settings-manager-2018-10-19...
```
