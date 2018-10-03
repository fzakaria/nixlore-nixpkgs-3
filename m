From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.6 -> 1.47.7
Date: Wed, 03 Oct 2018 19:02:46 +0000
Message-ID: <47790.c426759116@nixpkgs.nixlore.dev>
In-Reply-To: <47790@nixpkgs.nixlore.dev>
References: <47790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47790#issuecomment-426759116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47790&attempt_id=074d8826-53df-4af1-92f1-359ad708028d)

Attempted: help2man

Partial log (click to expand)
```
mkdir -p -- /nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7/share/man/ru/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7
shrinking /nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7/lib/help2man/bindtextdomain.so
gzipping man pages under /nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7/lib  /nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7/bin
patching script interpreter paths in /nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7
checking for references to /build in /nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7...
/nix/store/2lyf9zca1yyi8g3w9a9xsw48lvc50rh7-help2man-1.47.7
```
