From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 238 -> 239
Date: Sat, 04 Aug 2018 12:06:59 +0000
Message-ID: <44451.c410445019@nixpkgs.nixlore.dev>
In-Reply-To: <44451@nixpkgs.nixlore.dev>
References: <44451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44451#issuecomment-410445019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44451&attempt_id=b75baa81-4022-4675-a3df-b2d6640c1bc3)

Attempted: systemd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8p7h9k818vb8js8ks74fzppkmiyvyiw0-systemd-239-man
gzipping man pages under /nix/store/8p7h9k818vb8js8ks74fzppkmiyvyiw0-systemd-239-man/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8p7h9k818vb8js8ks74fzppkmiyvyiw0-systemd-239-man
checking for references to /build in /nix/store/8p7h9k818vb8js8ks74fzppkmiyvyiw0-systemd-239-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/53rvhqqyj1sbxx52wxvvrsj7rbi8g0n7-systemd-239-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/53rvhqqyj1sbxx52wxvvrsj7rbi8g0n7-systemd-239-dev/lib
patching script interpreter paths in /nix/store/53rvhqqyj1sbxx52wxvvrsj7rbi8g0n7-systemd-239-dev
checking for references to /build in /nix/store/53rvhqqyj1sbxx52wxvvrsj7rbi8g0n7-systemd-239-dev...
```
