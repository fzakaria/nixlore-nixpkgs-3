From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2018-05-21 -> 2018-08-05
Date: Wed, 08 Aug 2018 21:41:54 +0000
Message-ID: <44706.c411561809@nixpkgs.nixlore.dev>
In-Reply-To: <44706@nixpkgs.nixlore.dev>
References: <44706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44706#issuecomment-411561809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44706&attempt_id=7ed33e17-ad82-45f6-b0a2-2dada1cde124)

Attempted: kakoune

Partial log (click to expand)
```
install -m 0644 ../doc/kak.1.gz /nix/store/mn8qyrgkqxvr2ly5v17fri4jsgxjriww-kakoune-unstable-2018-08-05/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mn8qyrgkqxvr2ly5v17fri4jsgxjriww-kakoune-unstable-2018-08-05
shrinking /nix/store/mn8qyrgkqxvr2ly5v17fri4jsgxjriww-kakoune-unstable-2018-08-05/bin/kak
gzipping man pages under /nix/store/mn8qyrgkqxvr2ly5v17fri4jsgxjriww-kakoune-unstable-2018-08-05/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mn8qyrgkqxvr2ly5v17fri4jsgxjriww-kakoune-unstable-2018-08-05/bin
patching script interpreter paths in /nix/store/mn8qyrgkqxvr2ly5v17fri4jsgxjriww-kakoune-unstable-2018-08-05
checking for references to /build in /nix/store/mn8qyrgkqxvr2ly5v17fri4jsgxjriww-kakoune-unstable-2018-08-05...
/nix/store/mn8qyrgkqxvr2ly5v17fri4jsgxjriww-kakoune-unstable-2018-08-05
```
