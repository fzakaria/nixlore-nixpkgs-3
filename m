From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 4.2.6 -> 4.2.8
Date: Thu, 08 Mar 2018 22:40:51 +0000
Message-ID: <36577.c371650042@nixpkgs.nixlore.dev>
In-Reply-To: <36577@nixpkgs.nixlore.dev>
References: <36577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36577#issuecomment-371650042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36577&attempt_id=41078bd3-46a7-4e90-91d6-184c69a48a23)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wpccn0mfc52ia42cx83v2q7irnvi99gg-gramps-4.2.8
gzipping man pages under /nix/store/wpccn0mfc52ia42cx83v2q7irnvi99gg-gramps-4.2.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wpccn0mfc52ia42cx83v2q7irnvi99gg-gramps-4.2.8/lib  /nix/store/wpccn0mfc52ia42cx83v2q7irnvi99gg-gramps-4.2.8/bin
patching script interpreter paths in /nix/store/wpccn0mfc52ia42cx83v2q7irnvi99gg-gramps-4.2.8
/nix/store/wpccn0mfc52ia42cx83v2q7irnvi99gg-gramps-4.2.8/bin/.gramps-wrapped: interpreter directive changed from "python -O" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python -O"
checking for references to /build in /nix/store/wpccn0mfc52ia42cx83v2q7irnvi99gg-gramps-4.2.8...
wrapping `/nix/store/wpccn0mfc52ia42cx83v2q7irnvi99gg-gramps-4.2.8/bin/.gramps-wrapped'...
```
