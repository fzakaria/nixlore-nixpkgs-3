From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobby5: fix build
Date: Wed, 08 Aug 2018 01:25:19 +0000
Message-ID: <44651.c411253631@nixpkgs.nixlore.dev>
In-Reply-To: <44651@nixpkgs.nixlore.dev>
References: <44651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44651#issuecomment-411253631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44651&attempt_id=bb87b46a-509a-400a-9b2d-a3c757e27cca)

Attempted: gobby5, libinfinity

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/3x5gx11pkrbarygiazqiw7d59wh5cbfh-gobby-unstable-2018-04-03/bin/gobby-0.5
shrinking RPATHs of ELF executables and libraries in /nix/store/3x5gx11pkrbarygiazqiw7d59wh5cbfh-gobby-unstable-2018-04-03
shrinking /nix/store/3x5gx11pkrbarygiazqiw7d59wh5cbfh-gobby-unstable-2018-04-03/bin/.gobby-0.5-wrapped
gzipping man pages under /nix/store/3x5gx11pkrbarygiazqiw7d59wh5cbfh-gobby-unstable-2018-04-03/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3x5gx11pkrbarygiazqiw7d59wh5cbfh-gobby-unstable-2018-04-03/bin
patching script interpreter paths in /nix/store/3x5gx11pkrbarygiazqiw7d59wh5cbfh-gobby-unstable-2018-04-03
checking for references to /build in /nix/store/3x5gx11pkrbarygiazqiw7d59wh5cbfh-gobby-unstable-2018-04-03...
```
