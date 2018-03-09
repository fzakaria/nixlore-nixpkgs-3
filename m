From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.5
Date: Fri, 09 Mar 2018 19:59:38 +0000
Message-ID: <36682.c371929231@nixpkgs.nixlore.dev>
In-Reply-To: <36682@nixpkgs.nixlore.dev>
References: <36682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36682#issuecomment-371929231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36682&attempt_id=eb049bcd-26e4-4d0a-81b5-dca8b3056761)

Partial log (click to expand)
```
 man /nix/store/vrg5xrwfsdrb0v932nnkdsbjpqiyxza3-sbcl-1.4.5/share/man/man1/sbcl.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vrg5xrwfsdrb0v932nnkdsbjpqiyxza3-sbcl-1.4.5
shrinking /nix/store/vrg5xrwfsdrb0v932nnkdsbjpqiyxza3-sbcl-1.4.5/bin/sbcl
gzipping man pages under /nix/store/vrg5xrwfsdrb0v932nnkdsbjpqiyxza3-sbcl-1.4.5/share/man/
/nix/store/vrg5xrwfsdrb0v932nnkdsbjpqiyxza3-sbcl-1.4.5
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vrg5xrwfsdrb0v932nnkdsbjpqiyxza3-sbcl-1.4.5/lib  /nix/store/vrg5xrwfsdrb0v932nnkdsbjpqiyxza3-sbcl-1.4.5/bin 
patching script interpreter paths in /nix/store/vrg5xrwfsdrb0v932nnkdsbjpqiyxza3-sbcl-1.4.5
checking for references to /tmp/nix-build-sbcl-1.4.5.drv-0 in /nix/store/vrg5xrwfsdrb0v932nnkdsbjpqiyxza3-sbcl-1.4.5...
```
