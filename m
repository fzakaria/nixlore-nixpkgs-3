From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.16.2 -> 2.17.4
Date: Fri, 23 Nov 2018 10:50:31 +0000
Message-ID: <50919.c441209591@nixpkgs.nixlore.dev>
In-Reply-To: <50919@nixpkgs.nixlore.dev>
References: <50919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50919#issuecomment-441209591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50919&attempt_id=86094667-f30b-4273-928a-5bd4ab53ce8c)

Attempted: flexget

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hl5c0ga50zp1p8i01bxnhcb7ywjcpyml-FlexGet-2.17.14
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hl5c0ga50zp1p8i01bxnhcb7ywjcpyml-FlexGet-2.17.14/lib  /nix/store/hl5c0ga50zp1p8i01bxnhcb7ywjcpyml-FlexGet-2.17.14/bin
patching script interpreter paths in /nix/store/hl5c0ga50zp1p8i01bxnhcb7ywjcpyml-FlexGet-2.17.14
checking for references to /build in /nix/store/hl5c0ga50zp1p8i01bxnhcb7ywjcpyml-FlexGet-2.17.14...
wrapping `/nix/store/hl5c0ga50zp1p8i01bxnhcb7ywjcpyml-FlexGet-2.17.14/bin/flexget'...
wrapping `/nix/store/hl5c0ga50zp1p8i01bxnhcb7ywjcpyml-FlexGet-2.17.14/bin/flexget-headless'...
pytestcachePhase
cannot link '/nix/store/.links/03fn78l8c4d2j2kmnfylr4c5jhsvhwkpzbd0yszwrpr2a5dp6mys' to '/nix/store/hl5c0ga50zp1p8i01bxnhcb7ywjcpyml-FlexGet-2.17.14/lib/python2.7/site-packages/flexget/plugins/cli/history.pyc': No space left on device
```
