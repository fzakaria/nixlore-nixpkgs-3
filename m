From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: 0.11 -> 0.99
Date: Wed, 08 Aug 2018 03:59:35 +0000
Message-ID: <44661.c411277019@nixpkgs.nixlore.dev>
In-Reply-To: <44661@nixpkgs.nixlore.dev>
References: <44661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44661#issuecomment-411277019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44661&attempt_id=09084c8f-6c16-4744-bcc3-ed6f5e6976c0)

Attempted: xdg-desktop-portal-gtk

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5rhlnnlmri9kdxsl1c2mpkypgfswpd7w-xdg-desktop-portal-gtk-0.99
shrinking /nix/store/5rhlnnlmri9kdxsl1c2mpkypgfswpd7w-xdg-desktop-portal-gtk-0.99/libexec/xdg-desktop-portal-gtk
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5rhlnnlmri9kdxsl1c2mpkypgfswpd7w-xdg-desktop-portal-gtk-0.99/lib  /nix/store/5rhlnnlmri9kdxsl1c2mpkypgfswpd7w-xdg-desktop-portal-gtk-0.99/libexec
patching script interpreter paths in /nix/store/5rhlnnlmri9kdxsl1c2mpkypgfswpd7w-xdg-desktop-portal-gtk-0.99
checking for references to /build in /nix/store/5rhlnnlmri9kdxsl1c2mpkypgfswpd7w-xdg-desktop-portal-gtk-0.99...
/nix/store/5rhlnnlmri9kdxsl1c2mpkypgfswpd7w-xdg-desktop-portal-gtk-0.99
```
