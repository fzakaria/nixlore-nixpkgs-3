From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: 0.36, 0.38 and 0.40 update point releases
Date: Tue, 22 May 2018 10:45:56 +0000
Message-ID: <40873.c390946565@nixpkgs.nixlore.dev>
In-Reply-To: <40873@nixpkgs.nixlore.dev>
References: <40873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40873#issuecomment-390946565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40873&attempt_id=ee6a7227-6afc-49fc-acdb-7a93ea2304e0)

Attempted: vala_0_36, vala_0_40

Partial log (click to expand)
```
gzipping man pages under /nix/store/rc1a8dj8bhyj9sbifadsfxkna0plxqsr-vala-0.40.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rc1a8dj8bhyj9sbifadsfxkna0plxqsr-vala-0.40.6/lib  /nix/store/rc1a8dj8bhyj9sbifadsfxkna0plxqsr-vala-0.40.6/bin
patching script interpreter paths in /nix/store/rc1a8dj8bhyj9sbifadsfxkna0plxqsr-vala-0.40.6
/nix/store/rc1a8dj8bhyj9sbifadsfxkna0plxqsr-vala-0.40.6/bin/vala-gen-introspect-0.40: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rc1a8dj8bhyj9sbifadsfxkna0plxqsr-vala-0.40.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/3z1kzvrd0381frs3z2lfljh53qgw8pjc-vala-0.40.6-devdoc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3z1kzvrd0381frs3z2lfljh53qgw8pjc-vala-0.40.6-devdoc
checking for references to /build in /nix/store/3z1kzvrd0381frs3z2lfljh53qgw8pjc-vala-0.40.6-devdoc...
```
