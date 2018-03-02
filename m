From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Fri, 02 Mar 2018 09:32:10 +0000
Message-ID: <36142.c369869488@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369869488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36142&attempt_id=4c7066c2-08e9-4587-a31c-8c1c4e68ad25)

Partial log (click to expand)
```
find /nix/store/05fjrsnzcg2q1s851f5x2jqgm4yqm8p5-deepin-icon-theme-15.12.52/share/icons -type f -exec chmod 644 {} \;
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/05fjrsnzcg2q1s851f5x2jqgm4yqm8p5-deepin-icon-theme-15.12.52
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/05fjrsnzcg2q1s851f5x2jqgm4yqm8p5-deepin-icon-theme-15.12.52
checking for references to /build in /nix/store/05fjrsnzcg2q1s851f5x2jqgm4yqm8p5-deepin-icon-theme-15.12.52...
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: Cache file created successfully.
/nix/store/05fjrsnzcg2q1s851f5x2jqgm4yqm8p5-deepin-icon-theme-15.12.52
```
