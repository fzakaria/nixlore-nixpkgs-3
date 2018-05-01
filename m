From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guake: 3.2.0 -> 3.2.1
Date: Tue, 01 May 2018 13:52:06 +0000
Message-ID: <39774.c385675452@nixpkgs.nixlore.dev>
In-Reply-To: <39774@nixpkgs.nixlore.dev>
References: <39774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39774#issuecomment-385675452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39774&attempt_id=07f7b76d-5e30-43f0-b44f-b618e487d63f)

Attempted: guake

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/xrmfi9m1cfm5708m1p4y78iiib4821jc-guake-3.2.1/bin/guake
shrinking RPATHs of ELF executables and libraries in /nix/store/xrmfi9m1cfm5708m1p4y78iiib4821jc-guake-3.2.1
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xrmfi9m1cfm5708m1p4y78iiib4821jc-guake-3.2.1/lib  /nix/store/xrmfi9m1cfm5708m1p4y78iiib4821jc-guake-3.2.1/bin
patching script interpreter paths in /nix/store/xrmfi9m1cfm5708m1p4y78iiib4821jc-guake-3.2.1
checking for references to /build in /nix/store/xrmfi9m1cfm5708m1p4y78iiib4821jc-guake-3.2.1...
wrapping `/nix/store/xrmfi9m1cfm5708m1p4y78iiib4821jc-guake-3.2.1/bin/.guake-wrapped'...
/nix/store/xrmfi9m1cfm5708m1p4y78iiib4821jc-guake-3.2.1
```
