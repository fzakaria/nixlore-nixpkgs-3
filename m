From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPlugins: add YATP, drop exodus
Date: Sun, 18 Nov 2018 10:34:32 +0000
Message-ID: <46403.c439682596@nixpkgs.nixlore.dev>
In-Reply-To: <46403@nixpkgs.nixlore.dev>
References: <46403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46403#issuecomment-439682596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46403&attempt_id=1d5b3012-d114-4d00-b0d6-5a6e4be6abe4)

Attempted: kodiPlugins.simpleplugin, kodiPlugins.yatp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g2f8xy2crmmmxwhm76qfbywi334a9fwc-kodi-plugin-yatp-3.3.2
patching script interpreter paths in /nix/store/g2f8xy2crmmmxwhm76qfbywi334a9fwc-kodi-plugin-yatp-3.3.2
checking for references to /build/ in /nix/store/g2f8xy2crmmmxwhm76qfbywi334a9fwc-kodi-plugin-yatp-3.3.2...
/nix/store/nfb88k93q7hpslz14mg7s9mrb4z3vba9-kodi-plugin-simpleplugin-2.3.2
/nix/store/g2f8xy2crmmmxwhm76qfbywi334a9fwc-kodi-plugin-yatp-3.3.2
```
