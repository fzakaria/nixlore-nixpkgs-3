From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.15 -> 1.16
Date: Sun, 19 Aug 2018 21:17:14 +0000
Message-ID: <45123.c414156590@nixpkgs.nixlore.dev>
In-Reply-To: <45123@nixpkgs.nixlore.dev>
References: <45123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45123#issuecomment-414156590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45123&attempt_id=3649653a-b985-4fd7-a192-200ea6ff2f4e)

Attempted: xwayland

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f18d5jj1wkpcip9d1sam9wvcqwar97qi-xwayland-1.19.6
shrinking /nix/store/f18d5jj1wkpcip9d1sam9wvcqwar97qi-xwayland-1.19.6/bin/Xwayland
gzipping man pages under /nix/store/f18d5jj1wkpcip9d1sam9wvcqwar97qi-xwayland-1.19.6/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/f18d5jj1wkpcip9d1sam9wvcqwar97qi-xwayland-1.19.6/lib  /nix/store/f18d5jj1wkpcip9d1sam9wvcqwar97qi-xwayland-1.19.6/bin
patching script interpreter paths in /nix/store/f18d5jj1wkpcip9d1sam9wvcqwar97qi-xwayland-1.19.6
checking for references to /build in /nix/store/f18d5jj1wkpcip9d1sam9wvcqwar97qi-xwayland-1.19.6...
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
/nix/store/f18d5jj1wkpcip9d1sam9wvcqwar97qi-xwayland-1.19.6
```
