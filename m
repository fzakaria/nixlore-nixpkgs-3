From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.3 -> 5.1.4
Date: Mon, 30 Jul 2018 12:54:57 +0000
Message-ID: <44231.c408853141@nixpkgs.nixlore.dev>
In-Reply-To: <44231@nixpkgs.nixlore.dev>
References: <44231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44231#issuecomment-408853141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44231&attempt_id=6e2d7a1c-bbdf-4f19-be41-7b30a93478fc)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dq25r34034y6222k712f5282py84fn4j-dbeaver-ce-5.1.4
shrinking /nix/store/dq25r34034y6222k712f5282py84fn4j-dbeaver-ce-5.1.4/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.700.v20180518-1200/eclipse_1705.so
shrinking /nix/store/dq25r34034y6222k712f5282py84fn4j-dbeaver-ce-5.1.4/dbeaver/dbeaver
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dq25r34034y6222k712f5282py84fn4j-dbeaver-ce-5.1.4/bin
patching script interpreter paths in /nix/store/dq25r34034y6222k712f5282py84fn4j-dbeaver-ce-5.1.4
checking for references to /build in /nix/store/dq25r34034y6222k712f5282py84fn4j-dbeaver-ce-5.1.4...
/nix/store/dq25r34034y6222k712f5282py84fn4j-dbeaver-ce-5.1.4
```
