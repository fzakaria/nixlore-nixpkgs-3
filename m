From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efivar: 34 -> 35
Date: Thu, 12 Apr 2018 15:36:25 +0000
Message-ID: <38853.c380848706@nixpkgs.nixlore.dev>
In-Reply-To: <38853@nixpkgs.nixlore.dev>
References: <38853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38853#issuecomment-380848706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38853&attempt_id=1fd405b8-8624-45f9-af12-e42760c5fdc7)

Attempted: efivar

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jz0liw53mzkn0r5lb72k9xjj28a09z4k-efivar-35
shrinking /nix/store/jz0liw53mzkn0r5lb72k9xjj28a09z4k-efivar-35/bin/efivar
shrinking /nix/store/jz0liw53mzkn0r5lb72k9xjj28a09z4k-efivar-35/lib/libefiboot.so.1.35
shrinking /nix/store/jz0liw53mzkn0r5lb72k9xjj28a09z4k-efivar-35/lib/libefivar.so.1.35
gzipping man pages under /nix/store/jz0liw53mzkn0r5lb72k9xjj28a09z4k-efivar-35/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jz0liw53mzkn0r5lb72k9xjj28a09z4k-efivar-35/lib  /nix/store/jz0liw53mzkn0r5lb72k9xjj28a09z4k-efivar-35/bin
patching script interpreter paths in /nix/store/jz0liw53mzkn0r5lb72k9xjj28a09z4k-efivar-35
checking for references to /build in /nix/store/jz0liw53mzkn0r5lb72k9xjj28a09z4k-efivar-35...
/nix/store/jz0liw53mzkn0r5lb72k9xjj28a09z4k-efivar-35
```
