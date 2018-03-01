From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Thu, 01 Mar 2018 19:13:28 +0000
Message-ID: <36142.c369698446@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369698446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36142&attempt_id=4d0f9db0-a861-4cc9-a692-97dd1ec1a5a6)

Partial log (click to expand)
```
find /nix/store/ybblr0sr3pj4fvfzaj18y0fsv7x3pzv2-deepin-icon-theme-15.12.52/share/icons -type f -exec chmod 644 {} \;
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ybblr0sr3pj4fvfzaj18y0fsv7x3pzv2-deepin-icon-theme-15.12.52
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ybblr0sr3pj4fvfzaj18y0fsv7x3pzv2-deepin-icon-theme-15.12.52
checking for references to /tmp/nix-build-deepin-icon-theme-15.12.52.drv-0 in /nix/store/ybblr0sr3pj4fvfzaj18y0fsv7x3pzv2-deepin-icon-theme-15.12.52...
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: Cache file created successfully.
/nix/store/ybblr0sr3pj4fvfzaj18y0fsv7x3pzv2-deepin-icon-theme-15.12.52
```
