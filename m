From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwic: 0.7.6 -> 0.7.7
Date: Mon, 19 Nov 2018 09:27:01 +0000
Message-ID: <50692.c439826110@nixpkgs.nixlore.dev>
In-Reply-To: <50692@nixpkgs.nixlore.dev>
References: <50692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50692#issuecomment-439826110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50692&attempt_id=7002d472-90a1-49f6-b337-be0bf3c7f248)

Attempted: mwic

Partial log (click to expand)
```
install -p -D -m644 doc/mwic.1 /nix/store/vgijprl6j0ry11phd6pxnb4p70h2x74l-mwic-0.7.7/share/man/man1/mwic.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vgijprl6j0ry11phd6pxnb4p70h2x74l-mwic-0.7.7
gzipping man pages under /nix/store/vgijprl6j0ry11phd6pxnb4p70h2x74l-mwic-0.7.7/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vgijprl6j0ry11phd6pxnb4p70h2x74l-mwic-0.7.7/bin
patching script interpreter paths in /nix/store/vgijprl6j0ry11phd6pxnb4p70h2x74l-mwic-0.7.7
/nix/store/vgijprl6j0ry11phd6pxnb4p70h2x74l-mwic-0.7.7/bin/mwic: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/vgijprl6j0ry11phd6pxnb4p70h2x74l-mwic-0.7.7...
/nix/store/vgijprl6j0ry11phd6pxnb4p70h2x74l-mwic-0.7.7
```
