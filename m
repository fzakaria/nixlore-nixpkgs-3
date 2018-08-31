From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: 15.12.52 -> 15.12.59
Date: Fri, 31 Aug 2018 17:50:14 +0000
Message-ID: <45876.c417741722@nixpkgs.nixlore.dev>
In-Reply-To: <45876@nixpkgs.nixlore.dev>
References: <45876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45876#issuecomment-417741722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45876&attempt_id=e1c37596-58fb-4145-970c-b40484722385)

Attempted: deepin.deepin-icon-theme

Partial log (click to expand)
```
create link /nix/store/rndazxcix9nz4iywvz3j6p3slcjy9smd-deepin-icon-theme-15.12.59/share/icons/deepin/apps/48/media-player.svg to //nix/store/rndazxcix9nz4iywvz3j6p3slcjy9smd-deepin-icon-theme-15.12.59/share/icons/hicolor/48x48/apps/media-player.svg
Fix icon files permission
find /nix/store/rndazxcix9nz4iywvz3j6p3slcjy9smd-deepin-icon-theme-15.12.59/share/icons -type f -exec chmod 644 {} \;
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rndazxcix9nz4iywvz3j6p3slcjy9smd-deepin-icon-theme-15.12.59
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rndazxcix9nz4iywvz3j6p3slcjy9smd-deepin-icon-theme-15.12.59
checking for references to /build in /nix/store/rndazxcix9nz4iywvz3j6p3slcjy9smd-deepin-icon-theme-15.12.59...
/nix/store/rndazxcix9nz4iywvz3j6p3slcjy9smd-deepin-icon-theme-15.12.59
```
