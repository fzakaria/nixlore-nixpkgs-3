From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.2.4 -> 5.2.5
Date: Mon, 19 Nov 2018 02:10:28 +0000
Message-ID: <50659.c439751019@nixpkgs.nixlore.dev>
In-Reply-To: <50659@nixpkgs.nixlore.dev>
References: <50659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50659#issuecomment-439751019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50659&attempt_id=7537733f-e842-4ff5-b7c5-f258b2d47b39)

Attempted: dbeaver

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/055zpvzc74zyc5my70misc2vbynjlvzk-dbeaver-ce-5.2.5
shrinking /nix/store/055zpvzc74zyc5my70misc2vbynjlvzk-dbeaver-ce-5.2.5/dbeaver/plugins/org.eclipse.equinox.security.linux.x86_64_1.1.100.v20180827-1235/libkeystorelinuxnative.so
shrinking /nix/store/055zpvzc74zyc5my70misc2vbynjlvzk-dbeaver-ce-5.2.5/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.800.v20180827-1352/eclipse_1705.so
shrinking /nix/store/055zpvzc74zyc5my70misc2vbynjlvzk-dbeaver-ce-5.2.5/dbeaver/dbeaver
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/055zpvzc74zyc5my70misc2vbynjlvzk-dbeaver-ce-5.2.5/bin
patching script interpreter paths in /nix/store/055zpvzc74zyc5my70misc2vbynjlvzk-dbeaver-ce-5.2.5
checking for references to /build in /nix/store/055zpvzc74zyc5my70misc2vbynjlvzk-dbeaver-ce-5.2.5...
/nix/store/055zpvzc74zyc5my70misc2vbynjlvzk-dbeaver-ce-5.2.5
```
