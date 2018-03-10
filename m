From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.5
Date: Sat, 10 Mar 2018 18:40:12 +0000
Message-ID: <36682.c372053886@nixpkgs.nixlore.dev>
In-Reply-To: <36682@nixpkgs.nixlore.dev>
References: <36682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36682#issuecomment-372053886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36682&attempt_id=0bed11a8-1d47-438d-8b41-8bf7fe088980)

Partial log (click to expand)
```
 man /nix/store/4fwj711w2rqid6yam15xi7afhbczxjza-sbcl-1.4.5/share/man/man1/sbcl.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4fwj711w2rqid6yam15xi7afhbczxjza-sbcl-1.4.5
shrinking /nix/store/4fwj711w2rqid6yam15xi7afhbczxjza-sbcl-1.4.5/bin/sbcl
gzipping man pages under /nix/store/4fwj711w2rqid6yam15xi7afhbczxjza-sbcl-1.4.5/share/man/
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4fwj711w2rqid6yam15xi7afhbczxjza-sbcl-1.4.5/lib  /nix/store/4fwj711w2rqid6yam15xi7afhbczxjza-sbcl-1.4.5/bin
patching script interpreter paths in /nix/store/4fwj711w2rqid6yam15xi7afhbczxjza-sbcl-1.4.5
checking for references to /build in /nix/store/4fwj711w2rqid6yam15xi7afhbczxjza-sbcl-1.4.5...
/nix/store/4fwj711w2rqid6yam15xi7afhbczxjza-sbcl-1.4.5
```
