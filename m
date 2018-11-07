From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPlugins: add YATP, drop exodus
Date: Wed, 07 Nov 2018 08:40:44 +0000
Message-ID: <46403.c436546935@nixpkgs.nixlore.dev>
In-Reply-To: <46403@nixpkgs.nixlore.dev>
References: <46403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46403#issuecomment-436546935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46403&attempt_id=b8e1595e-dd79-4c8f-8f34-b52a5e0e1230)

Attempted: kodiPlugins.simpleplugin, kodiPlugins.yatp

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ry609fp15dzx2d8ybj4q0cnzyysysjgj-kodi-plugin-yatp-3.3.2
patching script interpreter paths in /nix/store/ry609fp15dzx2d8ybj4q0cnzyysysjgj-kodi-plugin-yatp-3.3.2
checking for references to /build in /nix/store/ry609fp15dzx2d8ybj4q0cnzyysysjgj-kodi-plugin-yatp-3.3.2...
/nix/store/8bdqk239zqb1mhl8wnwzb4j8fs40ppf6-kodi-plugin-simpleplugin-2.3.2
/nix/store/ry609fp15dzx2d8ybj4q0cnzyysysjgj-kodi-plugin-yatp-3.3.2
```
