From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, firefox-bin: 58.0.2 -> 59.0, firefos-esr: 52.6.0esr -> 52.7.0esr [Critical security fixes]
Date: Thu, 15 Mar 2018 06:08:41 +0000
Message-ID: <37040.c373270950@nixpkgs.nixlore.dev>
In-Reply-To: <37040@nixpkgs.nixlore.dev>
References: <37040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37040#issuecomment-373270950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37040&attempt_id=67f883cd-602b-458b-a99d-a336a0620f12)

Attempted: firefox

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5y7zz2rasmdrf4f4mavp828kilcvmzpp-adwaita-icon-theme-3.26.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/5y7zz2rasmdrf4f4mavp828kilcvmzpp-adwaita-icon-theme-3.26.1
checking for references to /tmp/nix-build-adwaita-icon-theme-3.26.1.drv-0 in /nix/store/5y7zz2rasmdrf4f4mavp828kilcvmzpp-adwaita-icon-theme-3.26.1...
cannot build derivation ‘/nix/store/772xb80hk8iq2d7sw4raa5alh6hv20a8-firefox-59.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/772xb80hk8iq2d7sw4raa5alh6hv20a8-firefox-59.0.drv’ failed
```
