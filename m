From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 5.19.1 -> 5.20
Date: Sun, 14 Oct 2018 00:24:01 +0000
Message-ID: <48349.c429586186@nixpkgs.nixlore.dev>
In-Reply-To: <48349@nixpkgs.nixlore.dev>
References: <48349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48349#issuecomment-429586186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48349&attempt_id=234ac4eb-5284-4879-a140-7efed11bcdfa)

Attempted: wcslib

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y0fd9lf83hr84lcg652fz7rwb9dy89dn-wcslib-5.20
shrinking /nix/store/y0fd9lf83hr84lcg652fz7rwb9dy89dn-wcslib-5.20/bin/fitshdr
shrinking /nix/store/y0fd9lf83hr84lcg652fz7rwb9dy89dn-wcslib-5.20/lib/libwcs.so.5.20
gzipping man pages under /nix/store/y0fd9lf83hr84lcg652fz7rwb9dy89dn-wcslib-5.20/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y0fd9lf83hr84lcg652fz7rwb9dy89dn-wcslib-5.20/lib  /nix/store/y0fd9lf83hr84lcg652fz7rwb9dy89dn-wcslib-5.20/bin
patching script interpreter paths in /nix/store/y0fd9lf83hr84lcg652fz7rwb9dy89dn-wcslib-5.20
checking for references to /build in /nix/store/y0fd9lf83hr84lcg652fz7rwb9dy89dn-wcslib-5.20...
/nix/store/y0fd9lf83hr84lcg652fz7rwb9dy89dn-wcslib-5.20
```
