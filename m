From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPlugins: add YATP, drop exodus
Date: Sun, 09 Sep 2018 00:37:58 +0000
Message-ID: <46403.c419682300@nixpkgs.nixlore.dev>
In-Reply-To: <46403@nixpkgs.nixlore.dev>
References: <46403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46403#issuecomment-419682300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46403&attempt_id=2a3e89e9-e82c-4941-ab54-7a4c2d79d41c)

Attempted: kodiPlugins.simpleplugin, kodiPlugins.yatp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/di7pwx7k9d56ir6hss8w6r9p6yk6x9sr-kodi-plugin-yatp-3.3.2
patching script interpreter paths in /nix/store/di7pwx7k9d56ir6hss8w6r9p6yk6x9sr-kodi-plugin-yatp-3.3.2
checking for references to /build in /nix/store/di7pwx7k9d56ir6hss8w6r9p6yk6x9sr-kodi-plugin-yatp-3.3.2...
/nix/store/pqmg5zj65iww13qmzjmi0scvy92d5sg0-kodi-plugin-simpleplugin-2.3.2
/nix/store/di7pwx7k9d56ir6hss8w6r9p6yk6x9sr-kodi-plugin-yatp-3.3.2
```
