From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgksu: fix build
Date: Tue, 13 Mar 2018 22:45:09 +0000
Message-ID: <36940.c372844273@nixpkgs.nixlore.dev>
In-Reply-To: <36940@nixpkgs.nixlore.dev>
References: <36940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36940#issuecomment-372844273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36940&attempt_id=444899a9-0cba-4b74-89df-2ecc48ca4b11)

Attempted: gksu

Partial log (click to expand)
```
Wrapping program /nix/store/4b8qq315zr3vbispsdrsj7jd7jyqrvr5-gksu-2.0.2/bin/gksudo
Wrapping program /nix/store/4b8qq315zr3vbispsdrsj7jd7jyqrvr5-gksu-2.0.2/bin/gksu
shrinking RPATHs of ELF executables and libraries in /nix/store/4b8qq315zr3vbispsdrsj7jd7jyqrvr5-gksu-2.0.2
shrinking /nix/store/4b8qq315zr3vbispsdrsj7jd7jyqrvr5-gksu-2.0.2/bin/.gksu-wrapped
gzipping man pages under /nix/store/4b8qq315zr3vbispsdrsj7jd7jyqrvr5-gksu-2.0.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4b8qq315zr3vbispsdrsj7jd7jyqrvr5-gksu-2.0.2/bin
patching script interpreter paths in /nix/store/4b8qq315zr3vbispsdrsj7jd7jyqrvr5-gksu-2.0.2
checking for references to /build in /nix/store/4b8qq315zr3vbispsdrsj7jd7jyqrvr5-gksu-2.0.2...
/nix/store/4b8qq315zr3vbispsdrsj7jd7jyqrvr5-gksu-2.0.2
```
