From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_intltool-debian-patch_-_fix_"error:_cannot_down?= =?utf-8?q?load_perl-5.22.patch_f=E2=80=A6?=
Date: Thu, 07 Jun 2018 14:00:57 +0000
Message-ID: <41611.c395430804@nixpkgs.nixlore.dev>
In-Reply-To: <41611@nixpkgs.nixlore.dev>
References: <41611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41611#issuecomment-395430804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41611&attempt_id=4017f347-2949-40ab-b924-f56fba17ed56)

Attempted: intltool

Partial log (click to expand)
```
 /nix/store/yrlzm8nkyzs5bwy7dhb1vhfzx936p6zn-coreutils-8.29/bin/install -c -m 644 Makefile.in.in '/nix/store/0hcxyqx9knn5hhz4j3603h8cgdbxhfcn-intltool-0.51.0/share/intltool'
make[2]: Leaving directory '/private/tmp/nix-build-intltool-0.51.0.drv-0/intltool-0.51.0'
make[1]: Leaving directory '/private/tmp/nix-build-intltool-0.51.0.drv-0/intltool-0.51.0'
post-installation fixup
gzipping man pages under /nix/store/0hcxyqx9knn5hhz4j3603h8cgdbxhfcn-intltool-0.51.0/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0hcxyqx9knn5hhz4j3603h8cgdbxhfcn-intltool-0.51.0/bin
patching script interpreter paths in /nix/store/0hcxyqx9knn5hhz4j3603h8cgdbxhfcn-intltool-0.51.0
/nix/store/0hcxyqx9knn5hhz4j3603h8cgdbxhfcn-intltool-0.51.0/bin/intltoolize: interpreter directive changed from " /bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/0hcxyqx9knn5hhz4j3603h8cgdbxhfcn-intltool-0.51.0
```
