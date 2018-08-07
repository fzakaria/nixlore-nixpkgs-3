From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: add x11Support for darwin
Date: Tue, 07 Aug 2018 18:21:54 +0000
Message-ID: <44630.c411153756@nixpkgs.nixlore.dev>
In-Reply-To: <44630@nixpkgs.nixlore.dev>
References: <44630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44630#issuecomment-411153756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44630&attempt_id=df7e3c92-51ce-4058-97f4-8e7d893edcdd)

Attempted: at-spi2-atk, at-spi2-core, gtk3

Partial log (click to expand)
```
/nix/store/fc7xsxpb2756bg8v6n92mss6i5kg1692-gtk+3-3.22.30/lib/libgtk-3.0.dylib: fixing dylib
/nix/store/fc7xsxpb2756bg8v6n92mss6i5kg1692-gtk+3-3.22.30/lib/libgailutil-3.0.dylib: fixing dylib
/nix/store/fc7xsxpb2756bg8v6n92mss6i5kg1692-gtk+3-3.22.30/lib/libgdk-3.0.dylib: fixing dylib
/nix/store/fc7xsxpb2756bg8v6n92mss6i5kg1692-gtk+3-3.22.30/lib/libgtk-3.0.dylib: fixing dylib
/nix/store/fc7xsxpb2756bg8v6n92mss6i5kg1692-gtk+3-3.22.30/lib/libgailutil-3.0.dylib: fixing dylib
/nix/store/fc7xsxpb2756bg8v6n92mss6i5kg1692-gtk+3-3.22.30/lib/libgdk-3.0.dylib: fixing dylib
gzipping man pages under /nix/store/bk06il886926g74jr0zxzh0zrn6cklps-gtk+3-3.22.30-dev/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bk06il886926g74jr0zxzh0zrn6cklps-gtk+3-3.22.30-dev/lib  /nix/store/bk06il886926g74jr0zxzh0zrn6cklps-gtk+3-3.22.30-dev/bin
patching script interpreter paths in /nix/store/bk06il886926g74jr0zxzh0zrn6cklps-gtk+3-3.22.30-dev
```
