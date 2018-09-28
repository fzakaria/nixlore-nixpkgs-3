From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot: 0.2.0 -> 0.2.1
Date: Fri, 28 Sep 2018 20:13:54 +0000
Message-ID: <47037.c425553074@nixpkgs.nixlore.dev>
In-Reply-To: <47037@nixpkgs.nixlore.dev>
References: <47037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47037#issuecomment-425553074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47037&attempt_id=0684eff2-2880-4a0b-9698-ededf934cbde)

Attempted: openshot-qt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/28jbgpqlldngha2asi724pnmww65lp3m-openshot-qt-2.4.2/bin/openshot-qt
shrinking RPATHs of ELF executables and libraries in /nix/store/28jbgpqlldngha2asi724pnmww65lp3m-openshot-qt-2.4.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/28jbgpqlldngha2asi724pnmww65lp3m-openshot-qt-2.4.2/lib  /nix/store/28jbgpqlldngha2asi724pnmww65lp3m-openshot-qt-2.4.2/bin
patching script interpreter paths in /nix/store/28jbgpqlldngha2asi724pnmww65lp3m-openshot-qt-2.4.2
checking for references to /build in /nix/store/28jbgpqlldngha2asi724pnmww65lp3m-openshot-qt-2.4.2...
wrapping `/nix/store/28jbgpqlldngha2asi724pnmww65lp3m-openshot-qt-2.4.2/bin/.openshot-qt-wrapped'...
postPatchMkspecs
```
