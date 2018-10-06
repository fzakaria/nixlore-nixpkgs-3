From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.2.0 -> 5.2.1
Date: Sat, 06 Oct 2018 02:56:45 +0000
Message-ID: <47951.c427540648@nixpkgs.nixlore.dev>
In-Reply-To: <47951@nixpkgs.nixlore.dev>
References: <47951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47951#issuecomment-427540648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47951&attempt_id=d8917536-66a6-4711-957f-e89029d15152)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2kspd43j8wgsbg83pcxvlin2qh9y4vxp-dbeaver-ce-5.2.1
shrinking /nix/store/2kspd43j8wgsbg83pcxvlin2qh9y4vxp-dbeaver-ce-5.2.1/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/2kspd43j8wgsbg83pcxvlin2qh9y4vxp-dbeaver-ce-5.2.1/dbeaver/dbeaver
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2kspd43j8wgsbg83pcxvlin2qh9y4vxp-dbeaver-ce-5.2.1/bin
patching script interpreter paths in /nix/store/2kspd43j8wgsbg83pcxvlin2qh9y4vxp-dbeaver-ce-5.2.1
checking for references to /build in /nix/store/2kspd43j8wgsbg83pcxvlin2qh9y4vxp-dbeaver-ce-5.2.1...
/nix/store/2kspd43j8wgsbg83pcxvlin2qh9y4vxp-dbeaver-ce-5.2.1
```
