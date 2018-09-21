From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netbsd: 7.1.2 -> 8.0
Date: Fri, 21 Sep 2018 04:41:35 +0000
Message-ID: <47098.c423411359@nixpkgs.nixlore.dev>
In-Reply-To: <47098@nixpkgs.nixlore.dev>
References: <47098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47098#issuecomment-423411359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47098&attempt_id=9a9bd066-de12-4c4d-98bb-a7ae99bf4710)

Attempted: netbsd.libcurses

Partial log (click to expand)
```
#   install  /nix/store/lqcxaf3isrb8wq2i4nvwpzq027pj1mah-bsd-libcurses-netbsd-8.0/share/man/html3/wvline.html
install -U -l h -o root -g wheel -m 444  /nix/store/lqcxaf3isrb8wq2i4nvwpzq027pj1mah-bsd-libcurses-netbsd-8.0/share/man/html3/curses_line.html /nix/store/lqcxaf3isrb8wq2i4nvwpzq027pj1mah-bsd-libcurses-netbsd-8.0/share/man/html3/wvline.html
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lqcxaf3isrb8wq2i4nvwpzq027pj1mah-bsd-libcurses-netbsd-8.0
shrinking /nix/store/lqcxaf3isrb8wq2i4nvwpzq027pj1mah-bsd-libcurses-netbsd-8.0/lib/libcurses.so.7.1
gzipping man pages under /nix/store/lqcxaf3isrb8wq2i4nvwpzq027pj1mah-bsd-libcurses-netbsd-8.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lqcxaf3isrb8wq2i4nvwpzq027pj1mah-bsd-libcurses-netbsd-8.0/lib
patching script interpreter paths in /nix/store/lqcxaf3isrb8wq2i4nvwpzq027pj1mah-bsd-libcurses-netbsd-8.0
checking for references to /build in /nix/store/lqcxaf3isrb8wq2i4nvwpzq027pj1mah-bsd-libcurses-netbsd-8.0...
```
