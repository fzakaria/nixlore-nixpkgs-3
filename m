From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Thu, 01 Mar 2018 18:01:23 +0000
Message-ID: <36142.c369677129@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369677129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36142&attempt_id=2fe9ee01-3ce5-4fc4-9560-637092c118c2)

Partial log (click to expand)
```
find /nix/store/r05w58xf8ln084c1gk7f1njajrzjp9w3-deepin-icon-theme-15.12.52/share/icons -type f -exec chmod 644 {} \;
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r05w58xf8ln084c1gk7f1njajrzjp9w3-deepin-icon-theme-15.12.52
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/r05w58xf8ln084c1gk7f1njajrzjp9w3-deepin-icon-theme-15.12.52
checking for references to /build in /nix/store/r05w58xf8ln084c1gk7f1njajrzjp9w3-deepin-icon-theme-15.12.52...
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: Cache file created successfully.
/nix/store/r05w58xf8ln084c1gk7f1njajrzjp9w3-deepin-icon-theme-15.12.52
```
