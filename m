From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxSVG: 1.5.13 -> 1.5.14
Date: Fri, 13 Jul 2018 01:25:45 +0000
Message-ID: <43449.c404697973@nixpkgs.nixlore.dev>
In-Reply-To: <43449@nixpkgs.nixlore.dev>
References: <43449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43449#issuecomment-404697973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43449&attempt_id=479a7dd2-251b-4e4e-8c80-3890ec491d5b)

Attempted: wxSVG

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p45fdkyh947m22y8mgjrm0iv0fnjb7rd-wxSVG-1.5.14
shrinking /nix/store/p45fdkyh947m22y8mgjrm0iv0fnjb7rd-wxSVG-1.5.14/bin/svgview
shrinking /nix/store/p45fdkyh947m22y8mgjrm0iv0fnjb7rd-wxSVG-1.5.14/lib/libwxsvg.so.3.10.6
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p45fdkyh947m22y8mgjrm0iv0fnjb7rd-wxSVG-1.5.14/lib  /nix/store/p45fdkyh947m22y8mgjrm0iv0fnjb7rd-wxSVG-1.5.14/bin
patching script interpreter paths in /nix/store/p45fdkyh947m22y8mgjrm0iv0fnjb7rd-wxSVG-1.5.14
checking for references to /build in /nix/store/p45fdkyh947m22y8mgjrm0iv0fnjb7rd-wxSVG-1.5.14...
/nix/store/p45fdkyh947m22y8mgjrm0iv0fnjb7rd-wxSVG-1.5.14
```
