From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.3 -> 2.6.4
Date: Mon, 07 May 2018 09:23:34 +0000
Message-ID: <40092.c387009576@nixpkgs.nixlore.dev>
In-Reply-To: <40092@nixpkgs.nixlore.dev>
References: <40092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40092#issuecomment-387009576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40092&attempt_id=c7edab37-055a-4a55-b7fd-147e9bb505e5)

Attempted: lynis

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5fich8s36sd4agnfiw7vszfbd4ln7x0y-lynis-2.6.4/bin
patching script interpreter paths in /nix/store/5fich8s36sd4agnfiw7vszfbd4ln7x0y-lynis-2.6.4
/nix/store/5fich8s36sd4agnfiw7vszfbd4ln7x0y-lynis-2.6.4/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/5fich8s36sd4agnfiw7vszfbd4ln7x0y-lynis-2.6.4
```
