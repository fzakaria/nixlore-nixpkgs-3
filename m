From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwic: 0.7.5 -> 0.7.6
Date: Thu, 20 Sep 2018 15:25:19 +0000
Message-ID: <46995.c423225818@nixpkgs.nixlore.dev>
In-Reply-To: <46995@nixpkgs.nixlore.dev>
References: <46995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46995#issuecomment-423225818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46995&attempt_id=70f25d05-d913-404e-9610-c5aea37ec1f6)

Attempted: mwic

Partial log (click to expand)
```
install -p -D -m644 doc/mwic.1 /nix/store/0c3x3jg32bbqf2igqp8nq5zfs3729ylv-mwic-0.7.6/share/man/man1/mwic.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0c3x3jg32bbqf2igqp8nq5zfs3729ylv-mwic-0.7.6
gzipping man pages under /nix/store/0c3x3jg32bbqf2igqp8nq5zfs3729ylv-mwic-0.7.6/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0c3x3jg32bbqf2igqp8nq5zfs3729ylv-mwic-0.7.6/bin
patching script interpreter paths in /nix/store/0c3x3jg32bbqf2igqp8nq5zfs3729ylv-mwic-0.7.6
/nix/store/0c3x3jg32bbqf2igqp8nq5zfs3729ylv-mwic-0.7.6/bin/mwic: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/0c3x3jg32bbqf2igqp8nq5zfs3729ylv-mwic-0.7.6...
/nix/store/0c3x3jg32bbqf2igqp8nq5zfs3729ylv-mwic-0.7.6
```
