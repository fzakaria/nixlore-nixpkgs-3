From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: add gtk2 dependency
Date: Sat, 14 Jul 2018 20:03:15 +0000
Message-ID: <43379.c405046537@nixpkgs.nixlore.dev>
In-Reply-To: <43379@nixpkgs.nixlore.dev>
References: <43379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43379#issuecomment-405046537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43379&attempt_id=d1664969-7a2e-4799-8476-c270fccc4ce8)

Attempted: electron

The following builds were skipped because they don't evaluate on aarch64-linux: rambox

Partial log (click to expand)
```
  inflating: /nix/store/8kmi3qy84qh39ji495lkbvnbj7ddyn9r-electron-1.8.2/lib/electron/locales/cs.pak
shrinking RPATHs of ELF executables and libraries in /nix/store/8kmi3qy84qh39ji495lkbvnbj7ddyn9r-electron-1.8.2
shrinking /nix/store/8kmi3qy84qh39ji495lkbvnbj7ddyn9r-electron-1.8.2/lib/electron/libnode.so
shrinking /nix/store/8kmi3qy84qh39ji495lkbvnbj7ddyn9r-electron-1.8.2/lib/electron/libffmpeg.so
shrinking /nix/store/8kmi3qy84qh39ji495lkbvnbj7ddyn9r-electron-1.8.2/lib/electron/electron
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8kmi3qy84qh39ji495lkbvnbj7ddyn9r-electron-1.8.2/lib  /nix/store/8kmi3qy84qh39ji495lkbvnbj7ddyn9r-electron-1.8.2/bin
patching script interpreter paths in /nix/store/8kmi3qy84qh39ji495lkbvnbj7ddyn9r-electron-1.8.2
checking for references to /build in /nix/store/8kmi3qy84qh39ji495lkbvnbj7ddyn9r-electron-1.8.2...
/nix/store/8kmi3qy84qh39ji495lkbvnbj7ddyn9r-electron-1.8.2
```
