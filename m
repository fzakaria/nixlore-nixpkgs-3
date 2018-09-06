From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi: implement `kodiWithPlugins`, add more plugins
Date: Thu, 06 Sep 2018 20:45:42 +0000
Message-ID: <46196.c419235383@nixpkgs.nixlore.dev>
In-Reply-To: <46196@nixpkgs.nixlore.dev>
References: <46196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46196#issuecomment-419235383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46196&attempt_id=cb9d6359-61cd-4e0e-a926-22a0b2a29fa4)

Attempted: kodi, kodiPlugins.simpleplugin, kodiPlugins.yatp

The following builds were skipped because they don't evaluate on x86_64-linux: kodiPlugins.steam-launcher

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0v7q2iifi2j10yfln9bkfa9h9j9ibcsy-kodi-plugin-yatp-3.3.2
patching script interpreter paths in /nix/store/0v7q2iifi2j10yfln9bkfa9h9j9ibcsy-kodi-plugin-yatp-3.3.2
checking for references to /build in /nix/store/0v7q2iifi2j10yfln9bkfa9h9j9ibcsy-kodi-plugin-yatp-3.3.2...
/nix/store/n90qpxp56f81k6s94hakrbndwv8c0flc-kodi-with-plugins-17.6
/nix/store/h51bg87wk936qlm7d0n53k165aif6zbg-kodi-plugin-simpleplugin-2.3.2
/nix/store/0v7q2iifi2j10yfln9bkfa9h9j9ibcsy-kodi-plugin-yatp-3.3.2
```
