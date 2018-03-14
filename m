From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: 0.7.3 -> 0.7.4
Date: Wed, 14 Mar 2018 22:14:04 +0000
Message-ID: <37030.c373192791@nixpkgs.nixlore.dev>
In-Reply-To: <37030@nixpkgs.nixlore.dev>
References: <37030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37030#issuecomment-373192791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37030&attempt_id=87d4251e-4a02-45b3-819d-b1b266749a3f)

Attempted: latte-dock

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n1ad51hdp3jagm7fx91gp3i580ghid4q-latte-dock-0.7.4
shrinking /nix/store/n1ad51hdp3jagm7fx91gp3i580ghid4q-latte-dock-0.7.4/bin/latte-dock
shrinking /nix/store/n1ad51hdp3jagm7fx91gp3i580ghid4q-latte-dock-0.7.4/lib/qt-5.10/qml/org/kde/latte/liblattedockplugin.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1ad51hdp3jagm7fx91gp3i580ghid4q-latte-dock-0.7.4/lib  /nix/store/n1ad51hdp3jagm7fx91gp3i580ghid4q-latte-dock-0.7.4/bin 
patching script interpreter paths in /nix/store/n1ad51hdp3jagm7fx91gp3i580ghid4q-latte-dock-0.7.4
checking for references to /tmp/nix-build-latte-dock-0.7.4.drv-0 in /nix/store/n1ad51hdp3jagm7fx91gp3i580ghid4q-latte-dock-0.7.4...
postPatchMkspecs
postPatchMkspecs
```
