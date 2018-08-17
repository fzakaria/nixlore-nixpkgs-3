From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: get rid of launcher script, only use makeWrapper
Date: Fri, 17 Aug 2018 15:07:37 +0000
Message-ID: <45270.c413895787@nixpkgs.nixlore.dev>
In-Reply-To: <45270@nixpkgs.nixlore.dev>
References: <45270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45270#issuecomment-413895787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45270&attempt_id=23933d31-4b4f-4005-b92d-f835aab72d96)

Attempted: jameica

Partial log (click to expand)
```
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3wjcacrlwdn5iliw5vwrrkxw51cm4lay-jameica-2.8.1-449
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3wjcacrlwdn5iliw5vwrrkxw51cm4lay-jameica-2.8.1-449/lib  /nix/store/3wjcacrlwdn5iliw5vwrrkxw51cm4lay-jameica-2.8.1-449/libexec  /nix/store/3wjcacrlwdn5iliw5vwrrkxw51cm4lay-jameica-2.8.1-449/bin
patching script interpreter paths in /nix/store/3wjcacrlwdn5iliw5vwrrkxw51cm4lay-jameica-2.8.1-449
checking for references to /build in /nix/store/3wjcacrlwdn5iliw5vwrrkxw51cm4lay-jameica-2.8.1-449...
/nix/store/3wjcacrlwdn5iliw5vwrrkxw51cm4lay-jameica-2.8.1-449
```
