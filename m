From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, firefox-bin: 58.0.2 -> 59.0, firefos-esr: 52.6.0esr -> 52.7.0esr [Critical security fixes]
Date: Thu, 15 Mar 2018 06:22:20 +0000
Message-ID: <37040.c373273145@nixpkgs.nixlore.dev>
In-Reply-To: <37040@nixpkgs.nixlore.dev>
References: <37040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37040#issuecomment-373273145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37040&attempt_id=dc4532a4-7f6f-4669-ac5e-7e0c01783562)

Attempted: firefox

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a970i2k2phxa4ibf2x2fwn6j1v5c6c8c-adwaita-icon-theme-3.26.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/a970i2k2phxa4ibf2x2fwn6j1v5c6c8c-adwaita-icon-theme-3.26.1
checking for references to /build in /nix/store/a970i2k2phxa4ibf2x2fwn6j1v5c6c8c-adwaita-icon-theme-3.26.1...
cannot build derivation '/nix/store/39zzdkpmidgwh58kcwfd2lgmqxpxy1mg-firefox-59.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/39zzdkpmidgwh58kcwfd2lgmqxpxy1mg-firefox-59.0.drv' failed
```
