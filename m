From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPlugins: add YATP, drop exodus
Date: Sun, 18 Nov 2018 11:14:17 +0000
Message-ID: <46403.c439684828@nixpkgs.nixlore.dev>
In-Reply-To: <46403@nixpkgs.nixlore.dev>
References: <46403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46403#issuecomment-439684828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46403&attempt_id=058defb3-7feb-4498-863a-50f04a47d58d)

Attempted: kodiPlugins.simpleplugin, kodiPlugins.yatp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/877i1b63q74dkvyg78zn24zms88ri9g9-kodi-plugin-yatp-3.3.2
patching script interpreter paths in /nix/store/877i1b63q74dkvyg78zn24zms88ri9g9-kodi-plugin-yatp-3.3.2
checking for references to /build/ in /nix/store/877i1b63q74dkvyg78zn24zms88ri9g9-kodi-plugin-yatp-3.3.2...
/nix/store/ff9mb8lsijldq46qnahy876mrdc9br8k-kodi-plugin-simpleplugin-2.3.2
/nix/store/877i1b63q74dkvyg78zn24zms88ri9g9-kodi-plugin-yatp-3.3.2
```
