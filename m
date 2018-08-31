From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: 15.12.52 -> 15.12.59
Date: Fri, 31 Aug 2018 16:43:24 +0000
Message-ID: <45876.c417723087@nixpkgs.nixlore.dev>
In-Reply-To: <45876@nixpkgs.nixlore.dev>
References: <45876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45876#issuecomment-417723087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45876&attempt_id=dd2f2cfc-97c6-4f7f-b952-24ea14f2cbab)

Attempted: deepin.deepin-icon-theme

Partial log (click to expand)
```
create link /nix/store/hikxdxlajj991ld231ix8k2bfr6arm89-deepin-icon-theme-15.12.59/share/icons/deepin/apps/48/media-player.svg to //nix/store/hikxdxlajj991ld231ix8k2bfr6arm89-deepin-icon-theme-15.12.59/share/icons/hicolor/48x48/apps/media-player.svg
Fix icon files permission
find /nix/store/hikxdxlajj991ld231ix8k2bfr6arm89-deepin-icon-theme-15.12.59/share/icons -type f -exec chmod 644 {} \;
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hikxdxlajj991ld231ix8k2bfr6arm89-deepin-icon-theme-15.12.59
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hikxdxlajj991ld231ix8k2bfr6arm89-deepin-icon-theme-15.12.59
checking for references to /build in /nix/store/hikxdxlajj991ld231ix8k2bfr6arm89-deepin-icon-theme-15.12.59...
/nix/store/hikxdxlajj991ld231ix8k2bfr6arm89-deepin-icon-theme-15.12.59
```
