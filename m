From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.clang_complete: fix path to libclang.so (backport)
Date: Sun, 21 Oct 2018 13:30:33 +0000
Message-ID: <48779.c431668936@nixpkgs.nixlore.dev>
In-Reply-To: <48779@nixpkgs.nixlore.dev>
References: <48779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48779#issuecomment-431668936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48779&attempt_id=298c3b14-6e3b-41e5-91dd-a20d578bd760)

Attempted: vimPlugins.clang_complete

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v72rhgj0hmyny71nr9sqx31vrsjcfdn4-vimplugin-clang_complete-2018-01-18
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v72rhgj0hmyny71nr9sqx31vrsjcfdn4-vimplugin-clang_complete-2018-01-18
checking for references to /build in /nix/store/v72rhgj0hmyny71nr9sqx31vrsjcfdn4-vimplugin-clang_complete-2018-01-18...
/nix/store/v72rhgj0hmyny71nr9sqx31vrsjcfdn4-vimplugin-clang_complete-2018-01-18
```
