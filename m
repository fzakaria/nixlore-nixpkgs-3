From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxSVG: 1.5.13 -> 1.5.14
Date: Fri, 13 Jul 2018 01:22:29 +0000
Message-ID: <43449.c404697494@nixpkgs.nixlore.dev>
In-Reply-To: <43449@nixpkgs.nixlore.dev>
References: <43449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43449#issuecomment-404697494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43449&attempt_id=9967c14b-a708-435e-8972-a05ad2611309)

Attempted: wxSVG

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8hn59hhap41xghkx6flr9has4f3a1dsn-wxSVG-1.5.14
shrinking /nix/store/8hn59hhap41xghkx6flr9has4f3a1dsn-wxSVG-1.5.14/lib/libwxsvg.so.3.10.6
shrinking /nix/store/8hn59hhap41xghkx6flr9has4f3a1dsn-wxSVG-1.5.14/bin/svgview
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8hn59hhap41xghkx6flr9has4f3a1dsn-wxSVG-1.5.14/lib  /nix/store/8hn59hhap41xghkx6flr9has4f3a1dsn-wxSVG-1.5.14/bin
patching script interpreter paths in /nix/store/8hn59hhap41xghkx6flr9has4f3a1dsn-wxSVG-1.5.14
checking for references to /build in /nix/store/8hn59hhap41xghkx6flr9has4f3a1dsn-wxSVG-1.5.14...
/nix/store/8hn59hhap41xghkx6flr9has4f3a1dsn-wxSVG-1.5.14
```
