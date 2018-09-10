From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.6 -> 5.2.0
Date: Mon, 10 Sep 2018 01:20:58 +0000
Message-ID: <46456.c419761326@nixpkgs.nixlore.dev>
In-Reply-To: <46456@nixpkgs.nixlore.dev>
References: <46456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46456#issuecomment-419761326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46456&attempt_id=deb1bba0-0933-425f-994a-f1fc982edd66)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w04vinlawr51gdy5w8ppmhy1issynpak-dbeaver-ce-5.2.0
shrinking /nix/store/w04vinlawr51gdy5w8ppmhy1issynpak-dbeaver-ce-5.2.0/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/w04vinlawr51gdy5w8ppmhy1issynpak-dbeaver-ce-5.2.0/dbeaver/dbeaver
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w04vinlawr51gdy5w8ppmhy1issynpak-dbeaver-ce-5.2.0/bin
patching script interpreter paths in /nix/store/w04vinlawr51gdy5w8ppmhy1issynpak-dbeaver-ce-5.2.0
checking for references to /build in /nix/store/w04vinlawr51gdy5w8ppmhy1issynpak-dbeaver-ce-5.2.0...
/nix/store/w04vinlawr51gdy5w8ppmhy1issynpak-dbeaver-ce-5.2.0
```
