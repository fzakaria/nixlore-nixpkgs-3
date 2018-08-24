From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-sipe: 1.23.2 -> 1.23.3
Date: Fri, 24 Aug 2018 06:43:59 +0000
Message-ID: <45547.c415667284@nixpkgs.nixlore.dev>
In-Reply-To: <45547@nixpkgs.nixlore.dev>
References: <45547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45547#issuecomment-415667284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45547&attempt_id=5d56e9ce-794c-4e59-bcda-840d5827acd2)

Attempted: pidgin-sipe

Partial log (click to expand)
```
146505947      4 -rw-r--r--   1  nixbld   nixbld        456 Aug 24 06:43 /nix/store/jzh8v47axs6fgdqky1nx37fc2xv4jws1-pidgin-sipe-1.23.3/share/appdata/pidgin-sipe.metainfo.xml
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jzh8v47axs6fgdqky1nx37fc2xv4jws1-pidgin-sipe-1.23.3
shrinking /nix/store/jzh8v47axs6fgdqky1nx37fc2xv4jws1-pidgin-sipe-1.23.3/lib/purple-2/libsipe.so
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/jzh8v47axs6fgdqky1nx37fc2xv4jws1-pidgin-sipe-1.23.3/lib
patching script interpreter paths in /nix/store/jzh8v47axs6fgdqky1nx37fc2xv4jws1-pidgin-sipe-1.23.3
checking for references to /build in /nix/store/jzh8v47axs6fgdqky1nx37fc2xv4jws1-pidgin-sipe-1.23.3...
/nix/store/jzh8v47axs6fgdqky1nx37fc2xv4jws1-pidgin-sipe-1.23.3
```
