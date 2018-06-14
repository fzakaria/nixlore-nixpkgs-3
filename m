From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-desktop: 1.20.3 -> 1.21.0
Date: Thu, 14 Jun 2018 10:43:13 +0000
Message-ID: <41991.c397251734@nixpkgs.nixlore.dev>
In-Reply-To: <41991@nixpkgs.nixlore.dev>
References: <41991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41991#issuecomment-397251734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41991&attempt_id=784af40f-3fa3-4eb7-8c7e-d7c96d73d9ac)

Attempted: mate.mate-desktop

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/c5lzjxy8lxlrkprp62hc9h212400jwwr-mate-desktop-1.21.0
shrinking /nix/store/c5lzjxy8lxlrkprp62hc9h212400jwwr-mate-desktop-1.21.0/bin/.mate-color-select-wrapped
shrinking /nix/store/c5lzjxy8lxlrkprp62hc9h212400jwwr-mate-desktop-1.21.0/bin/.mate-about-wrapped
shrinking /nix/store/c5lzjxy8lxlrkprp62hc9h212400jwwr-mate-desktop-1.21.0/lib/libmate-desktop-2.so.17.1.4
gzipping man pages under /nix/store/c5lzjxy8lxlrkprp62hc9h212400jwwr-mate-desktop-1.21.0/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c5lzjxy8lxlrkprp62hc9h212400jwwr-mate-desktop-1.21.0/lib  /nix/store/c5lzjxy8lxlrkprp62hc9h212400jwwr-mate-desktop-1.21.0/bin
patching script interpreter paths in /nix/store/c5lzjxy8lxlrkprp62hc9h212400jwwr-mate-desktop-1.21.0
checking for references to /build in /nix/store/c5lzjxy8lxlrkprp62hc9h212400jwwr-mate-desktop-1.21.0...
/nix/store/c5lzjxy8lxlrkprp62hc9h212400jwwr-mate-desktop-1.21.0
```
