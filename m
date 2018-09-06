From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi: implement `kodiWithPlugins`, add more plugins
Date: Thu, 06 Sep 2018 20:45:50 +0000
Message-ID: <46196.c419235423@nixpkgs.nixlore.dev>
In-Reply-To: <46196@nixpkgs.nixlore.dev>
References: <46196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46196#issuecomment-419235423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46196&attempt_id=9166b1d5-caf1-462d-b8ad-cf3d796160e8)

Attempted: kodiPlugins.simpleplugin, kodiPlugins.yatp

The following builds were skipped because they don't evaluate on aarch64-linux: kodi, kodiPlugins.steam-launcher

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fy0xvhfd5zk7gmrllwzcxhgqjqrh9jhm-kodi-plugin-yatp-3.3.2
patching script interpreter paths in /nix/store/fy0xvhfd5zk7gmrllwzcxhgqjqrh9jhm-kodi-plugin-yatp-3.3.2
checking for references to /build in /nix/store/fy0xvhfd5zk7gmrllwzcxhgqjqrh9jhm-kodi-plugin-yatp-3.3.2...
/nix/store/jvxdq68dlcy878gd0gppkd84nfalf65w-kodi-plugin-simpleplugin-2.3.2
/nix/store/fy0xvhfd5zk7gmrllwzcxhgqjqrh9jhm-kodi-plugin-yatp-3.3.2
```
