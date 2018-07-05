From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.eom: 1.20.1 -> 1.21.0
Date: Thu, 05 Jul 2018 17:16:35 +0000
Message-ID: <43028.c402792979@nixpkgs.nixlore.dev>
In-Reply-To: <43028@nixpkgs.nixlore.dev>
References: <43028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43028#issuecomment-402792979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43028&attempt_id=1d84e323-b673-496d-84d9-df9cf26c2055)

Attempted: mate.eom

Partial log (click to expand)
```
shrinking /nix/store/6as6nzsplz8ki7fd56ld3f7m8qaz60b7-eom-1.21.0/lib/eom/plugins/libstatusbar-date.so
shrinking /nix/store/6as6nzsplz8ki7fd56ld3f7m8qaz60b7-eom-1.21.0/lib/eom/plugins/libreload.so
shrinking /nix/store/6as6nzsplz8ki7fd56ld3f7m8qaz60b7-eom-1.21.0/lib/eom/plugins/libfullscreen.so
shrinking /nix/store/6as6nzsplz8ki7fd56ld3f7m8qaz60b7-eom-1.21.0/bin/.eom-wrapped
gzipping man pages under /nix/store/6as6nzsplz8ki7fd56ld3f7m8qaz60b7-eom-1.21.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6as6nzsplz8ki7fd56ld3f7m8qaz60b7-eom-1.21.0/lib  /nix/store/6as6nzsplz8ki7fd56ld3f7m8qaz60b7-eom-1.21.0/bin
patching script interpreter paths in /nix/store/6as6nzsplz8ki7fd56ld3f7m8qaz60b7-eom-1.21.0
checking for references to /build in /nix/store/6as6nzsplz8ki7fd56ld3f7m8qaz60b7-eom-1.21.0...
/nix/store/6as6nzsplz8ki7fd56ld3f7m8qaz60b7-eom-1.21.0
```
