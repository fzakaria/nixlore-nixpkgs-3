From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm_gtk_greeter: 2.0.5 -> 2.0.6
Date: Thu, 20 Sep 2018 17:51:34 +0000
Message-ID: <47021.c423274767@nixpkgs.nixlore.dev>
In-Reply-To: <47021@nixpkgs.nixlore.dev>
References: <47021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47021#issuecomment-423274767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47021&attempt_id=c4a00d10-9c52-4691-8f36-fe517e372ea2)

Attempted: lightdm_gtk_greeter

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/axm9m2a6611dx5gcrz2csq16hjp71a61-lightdm-gtk-greeter-2.0.6
shrinking /nix/store/axm9m2a6611dx5gcrz2csq16hjp71a61-lightdm-gtk-greeter-2.0.6/sbin/.lightdm-gtk-greeter-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/axm9m2a6611dx5gcrz2csq16hjp71a61-lightdm-gtk-greeter-2.0.6/sbin
patching script interpreter paths in /nix/store/axm9m2a6611dx5gcrz2csq16hjp71a61-lightdm-gtk-greeter-2.0.6
checking for references to /build in /nix/store/axm9m2a6611dx5gcrz2csq16hjp71a61-lightdm-gtk-greeter-2.0.6...
moving /nix/store/axm9m2a6611dx5gcrz2csq16hjp71a61-lightdm-gtk-greeter-2.0.6/sbin/* to /nix/store/axm9m2a6611dx5gcrz2csq16hjp71a61-lightdm-gtk-greeter-2.0.6/bin
/nix/store/axm9m2a6611dx5gcrz2csq16hjp71a61-lightdm-gtk-greeter-2.0.6
```
