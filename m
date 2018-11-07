From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPlugins: add YATP, drop exodus
Date: Wed, 07 Nov 2018 08:33:50 +0000
Message-ID: <46403.c436545224@nixpkgs.nixlore.dev>
In-Reply-To: <46403@nixpkgs.nixlore.dev>
References: <46403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46403#issuecomment-436545224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46403&attempt_id=c9d70821-b8be-44bf-92ca-95688690cc84)

Attempted: kodiPlugins.simpleplugin, kodiPlugins.yatp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5q70fxc1mpx9z4g4vw5snlxv02h7biym-kodi-plugin-yatp-3.3.2
patching script interpreter paths in /nix/store/5q70fxc1mpx9z4g4vw5snlxv02h7biym-kodi-plugin-yatp-3.3.2
checking for references to /build in /nix/store/5q70fxc1mpx9z4g4vw5snlxv02h7biym-kodi-plugin-yatp-3.3.2...
/nix/store/mckn472sakvmhkm6s7qw1dsi6yqpf44r-kodi-plugin-simpleplugin-2.3.2
/nix/store/5q70fxc1mpx9z4g4vw5snlxv02h7biym-kodi-plugin-yatp-3.3.2
```
