From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: 15.12.52 -> 15.12.59
Date: Fri, 31 Aug 2018 16:43:40 +0000
Message-ID: <45876.c417723188@nixpkgs.nixlore.dev>
In-Reply-To: <45876@nixpkgs.nixlore.dev>
References: <45876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45876#issuecomment-417723188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45876&attempt_id=88aba773-3269-494d-b18b-39d5f5e1b9be)

Attempted: deepin.deepin-icon-theme

Partial log (click to expand)
```
create link /nix/store/s103n2yqghvw42z3nv4yc9fnw2mrjmg4-deepin-icon-theme-15.12.59/share/icons/deepin/status/48/notification-change-language-failed.svg to //nix/store/s103n2yqghvw42z3nv4yc9fnw2mrjmg4-deepin-icon-theme-15.12.59/share/icons/hicolor/48x48/status/notification-change-language-failed.svg
create link /nix/store/s103n2yqghvw42z3nv4yc9fnw2mrjmg4-deepin-icon-theme-15.12.59/share/icons/deepin/status/48/notification-change-language-finished.svg to //nix/store/s103n2yqghvw42z3nv4yc9fnw2mrjmg4-deepin-icon-theme-15.12.59/share/icons/hicolor/48x48/status/notification-change-language-finished.svg
create link /nix/store/s103n2yqghvw42z3nv4yc9fnw2mrjmg4-deepin-icon-theme-15.12.59/share/icons/deepin/apps/48/media-player.svg to //nix/store/s103n2yqghvw42z3nv4yc9fnw2mrjmg4-deepin-icon-theme-15.12.59/share/icons/hicolor/48x48/apps/media-player.svg
Fix icon files permission
find /nix/store/s103n2yqghvw42z3nv4yc9fnw2mrjmg4-deepin-icon-theme-15.12.59/share/icons -type f -exec chmod 644 {} \;
glibPreFixupPhase
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/s103n2yqghvw42z3nv4yc9fnw2mrjmg4-deepin-icon-theme-15.12.59
/nix/store/s103n2yqghvw42z3nv4yc9fnw2mrjmg4-deepin-icon-theme-15.12.59
```
