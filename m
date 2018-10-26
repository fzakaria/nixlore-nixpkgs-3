From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: symlinkJoin all plugins
Date: Fri, 26 Oct 2018 10:17:32 +0000
Message-ID: <49141.c433361014@nixpkgs.nixlore.dev>
In-Reply-To: <49141@nixpkgs.nixlore.dev>
References: <49141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49141#issuecomment-433361014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49141&attempt_id=a57ce5db-786b-47d7-af25-ec258a4c335b)

Attempted: zathura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q84q4fsg62k1psccdyvl5mvl30bcyj1g-zathura-djvu-0.2.8
shrinking /nix/store/q84q4fsg62k1psccdyvl5mvl30bcyj1g-zathura-djvu-0.2.8/lib/zathura/libdjvu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q84q4fsg62k1psccdyvl5mvl30bcyj1g-zathura-djvu-0.2.8/lib
patching script interpreter paths in /nix/store/q84q4fsg62k1psccdyvl5mvl30bcyj1g-zathura-djvu-0.2.8
checking for references to /build in /nix/store/q84q4fsg62k1psccdyvl5mvl30bcyj1g-zathura-djvu-0.2.8...
building '/nix/store/dm2g71dq29n3grhbp9mk9jsxwyir7l5j-zathura-with-plugins-0.4.1.drv'...
/nix/store/7c2ww9diw9rbxswj1p4z15f6qg7niblg-zathura-with-plugins-0.4.1
```
