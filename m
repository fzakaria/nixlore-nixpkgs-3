From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intltool-debian-patch_-_fix_"error:_cannot_down?= =?utf-8?q?load_perl-5.22.patch_f=E2=80=A6?=
Date: Thu, 07 Jun 2018 14:00:41 +0000
Message-ID: <41611.c395430715@nixpkgs.nixlore.dev>
In-Reply-To: <41611@nixpkgs.nixlore.dev>
References: <41611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41611#issuecomment-395430715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41611&attempt_id=b00d7f8c-fdbf-456c-996d-47bf38fbdd19)

Attempted: intltool

Partial log (click to expand)
```
make[1]: Leaving directory '/build/intltool-0.51.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4mhwss6g0sgcvqqi61dcglb37kh68l18-intltool-0.51.0
gzipping man pages under /nix/store/4mhwss6g0sgcvqqi61dcglb37kh68l18-intltool-0.51.0/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4mhwss6g0sgcvqqi61dcglb37kh68l18-intltool-0.51.0/bin
patching script interpreter paths in /nix/store/4mhwss6g0sgcvqqi61dcglb37kh68l18-intltool-0.51.0
/nix/store/4mhwss6g0sgcvqqi61dcglb37kh68l18-intltool-0.51.0/bin/intltoolize: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/4mhwss6g0sgcvqqi61dcglb37kh68l18-intltool-0.51.0...
/nix/store/4mhwss6g0sgcvqqi61dcglb37kh68l18-intltool-0.51.0
```
