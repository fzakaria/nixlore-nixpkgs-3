From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPlugins: add YATP, drop exodus
Date: Sun, 09 Sep 2018 14:55:21 +0000
Message-ID: <46403.c419721417@nixpkgs.nixlore.dev>
In-Reply-To: <46403@nixpkgs.nixlore.dev>
References: <46403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46403#issuecomment-419721417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46403&attempt_id=3352e5cf-0c32-4c50-bddf-23b012719b33)

Attempted: kodiPlugins.simpleplugin, kodiPlugins.yatp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n0haxi1w4gh4jqgh3jix1jhpvcf3kgn1-kodi-plugin-yatp-3.3.2
patching script interpreter paths in /nix/store/n0haxi1w4gh4jqgh3jix1jhpvcf3kgn1-kodi-plugin-yatp-3.3.2
checking for references to /build in /nix/store/n0haxi1w4gh4jqgh3jix1jhpvcf3kgn1-kodi-plugin-yatp-3.3.2...
/nix/store/pqmg5zj65iww13qmzjmi0scvy92d5sg0-kodi-plugin-simpleplugin-2.3.2
/nix/store/n0haxi1w4gh4jqgh3jix1jhpvcf3kgn1-kodi-plugin-yatp-3.3.2
```
