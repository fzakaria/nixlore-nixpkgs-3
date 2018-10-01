From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-xfce-icon-theme: 0.13 -> 0.13.1
Date: Mon, 01 Oct 2018 19:28:24 +0000
Message-ID: <47614.c426032849@nixpkgs.nixlore.dev>
In-Reply-To: <47614@nixpkgs.nixlore.dev>
References: <47614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47614#issuecomment-426032849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47614&attempt_id=28da749c-7b32-4745-8d4b-ff8f59f47cae)

Attempted: elementary-xfce-icon-theme

Partial log (click to expand)
```
gtk-update-icon-cache -f //nix/store/d3wmq624f26czjbjxxgn4p8vcnd5hcw2-elementary-xfce-icon-theme-0.13.1/share/icons/elementary-xfce-darkest
gtk-update-icon-cache: Cache file created successfully.
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d3wmq624f26czjbjxxgn4p8vcnd5hcw2-elementary-xfce-icon-theme-0.13.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d3wmq624f26czjbjxxgn4p8vcnd5hcw2-elementary-xfce-icon-theme-0.13.1
checking for references to /build in /nix/store/d3wmq624f26czjbjxxgn4p8vcnd5hcw2-elementary-xfce-icon-theme-0.13.1...
/nix/store/d3wmq624f26czjbjxxgn4p8vcnd5hcw2-elementary-xfce-icon-theme-0.13.1
```
