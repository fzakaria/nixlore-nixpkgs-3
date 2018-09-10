From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPlugins: add YATP, drop exodus
Date: Mon, 10 Sep 2018 18:10:31 +0000
Message-ID: <46403.c420007786@nixpkgs.nixlore.dev>
In-Reply-To: <46403@nixpkgs.nixlore.dev>
References: <46403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46403#issuecomment-420007786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46403&attempt_id=74ac8885-835e-4d34-a8a7-c35fbbe34c61)

Attempted: kodiPlugins.simpleplugin, kodiPlugins.yatp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/583wjlmz11b0g16d6v24b7xwbm2rgdzb-kodi-plugin-yatp-3.3.2
patching script interpreter paths in /nix/store/583wjlmz11b0g16d6v24b7xwbm2rgdzb-kodi-plugin-yatp-3.3.2
checking for references to /build in /nix/store/583wjlmz11b0g16d6v24b7xwbm2rgdzb-kodi-plugin-yatp-3.3.2...
/nix/store/jvxdq68dlcy878gd0gppkd84nfalf65w-kodi-plugin-simpleplugin-2.3.2
/nix/store/583wjlmz11b0g16d6v24b7xwbm2rgdzb-kodi-plugin-yatp-3.3.2
```
