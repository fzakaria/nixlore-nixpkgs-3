From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.28 -> 0.29
Date: Sat, 31 Mar 2018 13:38:57 +0000
Message-ID: <38212.c377693722@nixpkgs.nixlore.dev>
In-Reply-To: <38212@nixpkgs.nixlore.dev>
References: <38212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38212#issuecomment-377693722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38212&attempt_id=4f722d76-1801-4954-ab8e-54001fa69965)

Attempted: libwacom

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ncx9npyma766bqg292sskwp66vzz01ds-libwacom-0.29
shrinking /nix/store/ncx9npyma766bqg292sskwp66vzz01ds-libwacom-0.29/bin/libwacom-list-local-devices
shrinking /nix/store/ncx9npyma766bqg292sskwp66vzz01ds-libwacom-0.29/lib/libwacom.so.2.6.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ncx9npyma766bqg292sskwp66vzz01ds-libwacom-0.29/lib  /nix/store/ncx9npyma766bqg292sskwp66vzz01ds-libwacom-0.29/bin
patching script interpreter paths in /nix/store/ncx9npyma766bqg292sskwp66vzz01ds-libwacom-0.29
checking for references to /tmp/nix-build-libwacom-0.29.drv-0 in /nix/store/ncx9npyma766bqg292sskwp66vzz01ds-libwacom-0.29...
/nix/store/ncx9npyma766bqg292sskwp66vzz01ds-libwacom-0.29
```
