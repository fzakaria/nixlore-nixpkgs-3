From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Fri, 02 Mar 2018 09:25:16 +0000
Message-ID: <36142.c369867512@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369867512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36142&attempt_id=f71dca31-ad77-4021-9a6a-632e2b0d1a5a)

Partial log (click to expand)
```
find /nix/store/lmvyms2zq4j039ynq3095jwzp1gqji0s-deepin-icon-theme-15.12.52/share/icons -type f -exec chmod 644 {} \;
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lmvyms2zq4j039ynq3095jwzp1gqji0s-deepin-icon-theme-15.12.52
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/lmvyms2zq4j039ynq3095jwzp1gqji0s-deepin-icon-theme-15.12.52
checking for references to /tmp/nix-build-deepin-icon-theme-15.12.52.drv-0 in /nix/store/lmvyms2zq4j039ynq3095jwzp1gqji0s-deepin-icon-theme-15.12.52...
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: Cache file created successfully.
/nix/store/lmvyms2zq4j039ynq3095jwzp1gqji0s-deepin-icon-theme-15.12.52
```
