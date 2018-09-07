From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 0.7.18 -> 0.7.18.1
Date: Fri, 07 Sep 2018 06:37:32 +0000
Message-ID: <46289.c419338391@nixpkgs.nixlore.dev>
In-Reply-To: <46289@nixpkgs.nixlore.dev>
References: <46289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46289#issuecomment-419338391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46289&attempt_id=eba7861e-5df2-4000-a638-a3fb278f6b41)

Attempted: duplicity

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lfc01znc7r9i5bk92jbz1myps8hsyiv4-duplicity-0.7.18.1
shrinking /nix/store/lfc01znc7r9i5bk92jbz1myps8hsyiv4-duplicity-0.7.18.1/lib/python2.7/site-packages/duplicity/_librsync.so
gzipping man pages under /nix/store/lfc01znc7r9i5bk92jbz1myps8hsyiv4-duplicity-0.7.18.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lfc01znc7r9i5bk92jbz1myps8hsyiv4-duplicity-0.7.18.1/lib  /nix/store/lfc01znc7r9i5bk92jbz1myps8hsyiv4-duplicity-0.7.18.1/bin
patching script interpreter paths in /nix/store/lfc01znc7r9i5bk92jbz1myps8hsyiv4-duplicity-0.7.18.1
checking for references to /build in /nix/store/lfc01znc7r9i5bk92jbz1myps8hsyiv4-duplicity-0.7.18.1...
wrapping `/nix/store/lfc01znc7r9i5bk92jbz1myps8hsyiv4-duplicity-0.7.18.1/bin/..duplicity-wrapped-wrapped'...
wrapping `/nix/store/lfc01znc7r9i5bk92jbz1myps8hsyiv4-duplicity-0.7.18.1/bin/.rdiffdir-wrapped'...
```
