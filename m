From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elementary-xfce-icon-theme: 0.12 -> 0.13
Date: Mon, 17 Sep 2018 22:48:40 +0000
Message-ID: <46809.c422196743@nixpkgs.nixlore.dev>
In-Reply-To: <46809@nixpkgs.nixlore.dev>
References: <46809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46809#issuecomment-422196743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46809&attempt_id=bd7b41ba-ecd6-416d-bc2d-f55d078fa183)

Attempted: elementary-xfce-icon-theme

Partial log (click to expand)
```
gtk-update-icon-cache -f //nix/store/mf7i20sivgz7y6krxfa0rx6444j2bgpq-elementary-xfce-icon-theme-0.13/share/icons/elementary-xfce-darkest
gtk-update-icon-cache: Cache file created successfully.
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mf7i20sivgz7y6krxfa0rx6444j2bgpq-elementary-xfce-icon-theme-0.13
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mf7i20sivgz7y6krxfa0rx6444j2bgpq-elementary-xfce-icon-theme-0.13
checking for references to /build in /nix/store/mf7i20sivgz7y6krxfa0rx6444j2bgpq-elementary-xfce-icon-theme-0.13...
/nix/store/mf7i20sivgz7y6krxfa0rx6444j2bgpq-elementary-xfce-icon-theme-0.13
```
