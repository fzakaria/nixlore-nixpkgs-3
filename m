From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intltool-debian-patch_-_fix_"error:_cannot_down?= =?utf-8?q?load_perl-5.22.patch_f=E2=80=A6?=
Date: Thu, 07 Jun 2018 14:00:43 +0000
Message-ID: <41611.c395430727@nixpkgs.nixlore.dev>
In-Reply-To: <41611@nixpkgs.nixlore.dev>
References: <41611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41611#issuecomment-395430727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41611&attempt_id=3abfba12-be8c-44c5-9681-7686a7f59ad3)

Attempted: intltool

Partial log (click to expand)
```
make[1]: Leaving directory '/build/intltool-0.51.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x4rsvw93lf3gisp4jwfsjjjhi7kjvq2c-intltool-0.51.0
gzipping man pages under /nix/store/x4rsvw93lf3gisp4jwfsjjjhi7kjvq2c-intltool-0.51.0/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x4rsvw93lf3gisp4jwfsjjjhi7kjvq2c-intltool-0.51.0/bin
patching script interpreter paths in /nix/store/x4rsvw93lf3gisp4jwfsjjjhi7kjvq2c-intltool-0.51.0
/nix/store/x4rsvw93lf3gisp4jwfsjjjhi7kjvq2c-intltool-0.51.0/bin/intltoolize: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/x4rsvw93lf3gisp4jwfsjjjhi7kjvq2c-intltool-0.51.0...
/nix/store/x4rsvw93lf3gisp4jwfsjjjhi7kjvq2c-intltool-0.51.0
```
