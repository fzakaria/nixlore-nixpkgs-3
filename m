From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPlugins: add YATP, drop exodus
Date: Sat, 08 Sep 2018 23:45:09 +0000
Message-ID: <46403.c419680314@nixpkgs.nixlore.dev>
In-Reply-To: <46403@nixpkgs.nixlore.dev>
References: <46403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46403#issuecomment-419680314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46403&attempt_id=4ac43717-0f0c-4793-8676-c0d14193bba0)

Attempted: kodiPlugins.simpleplugin, kodiPlugins.yatp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0v6x9xqpmyip96mhb7dvnpivqbdnzcqg-kodi-plugin-yatp-3.3.2
patching script interpreter paths in /nix/store/0v6x9xqpmyip96mhb7dvnpivqbdnzcqg-kodi-plugin-yatp-3.3.2
checking for references to /build in /nix/store/0v6x9xqpmyip96mhb7dvnpivqbdnzcqg-kodi-plugin-yatp-3.3.2...
/nix/store/bvnbh70qlxdjhp2dafj69zn8c36zzh1h-kodi-plugin-simpleplugin-2.3.2
/nix/store/0v6x9xqpmyip96mhb7dvnpivqbdnzcqg-kodi-plugin-yatp-3.3.2
```
