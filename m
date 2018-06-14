From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg1orig: 1.4.22 -> 1.4.23
Date: Thu, 14 Jun 2018 15:08:37 +0000
Message-ID: <42015.c397330012@nixpkgs.nixlore.dev>
In-Reply-To: <42015@nixpkgs.nixlore.dev>
References: <42015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42015#issuecomment-397330012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42015&attempt_id=07c439a7-8c2b-4479-9107-195993362547)

Attempted: gnupg1orig

Partial log (click to expand)
```
shrinking /nix/store/s4kdw28n0ssawinw5vjvzlznsr13qsgl-gnupg-1.4.23/bin/gpgv
shrinking /nix/store/s4kdw28n0ssawinw5vjvzlznsr13qsgl-gnupg-1.4.23/bin/gpg
shrinking /nix/store/s4kdw28n0ssawinw5vjvzlznsr13qsgl-gnupg-1.4.23/bin/gpgsplit
gzipping man pages under /nix/store/s4kdw28n0ssawinw5vjvzlznsr13qsgl-gnupg-1.4.23/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4kdw28n0ssawinw5vjvzlznsr13qsgl-gnupg-1.4.23/libexec  /nix/store/s4kdw28n0ssawinw5vjvzlznsr13qsgl-gnupg-1.4.23/bin
patching script interpreter paths in /nix/store/s4kdw28n0ssawinw5vjvzlznsr13qsgl-gnupg-1.4.23
/nix/store/s4kdw28n0ssawinw5vjvzlznsr13qsgl-gnupg-1.4.23/bin/gpg-zip: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/s4kdw28n0ssawinw5vjvzlznsr13qsgl-gnupg-1.4.23...
/nix/store/s4kdw28n0ssawinw5vjvzlznsr13qsgl-gnupg-1.4.23
```
