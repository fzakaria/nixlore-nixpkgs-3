From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Sat, 24 Mar 2018 23:55:23 +0000
Message-ID: <30429.c375933688@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-375933688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=385f5317-f230-4de1-a123-f01baeade6c1)

Attempted: alot, gpgme

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l6j4m4518fd969w7l68psw5a8v9d8ps1-python2.7-alot-0.7
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6j4m4518fd969w7l68psw5a8v9d8ps1-python2.7-alot-0.7/lib  /nix/store/l6j4m4518fd969w7l68psw5a8v9d8ps1-python2.7-alot-0.7/bin
patching script interpreter paths in /nix/store/l6j4m4518fd969w7l68psw5a8v9d8ps1-python2.7-alot-0.7
checking for references to /build in /nix/store/l6j4m4518fd969w7l68psw5a8v9d8ps1-python2.7-alot-0.7...
wrapping `/nix/store/l6j4m4518fd969w7l68psw5a8v9d8ps1-python2.7-alot-0.7/bin/alot'...
/nix/store/l6j4m4518fd969w7l68psw5a8v9d8ps1-python2.7-alot-0.7
/nix/store/0clchyfabn9cvv2qh1m0anhq5hmn25hb-gpgme-1.10.0
```
