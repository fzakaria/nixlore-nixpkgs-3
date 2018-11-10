From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: 0.12.2 -> 0.12.3
Date: Sat, 10 Nov 2018 17:58:47 +0000
Message-ID: <50196.c437603357@nixpkgs.nixlore.dev>
In-Reply-To: <50196@nixpkgs.nixlore.dev>
References: <50196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50196#issuecomment-437603357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50196&attempt_id=6623833e-fcbf-457b-870b-c3e8b0a8f394)

Attempted: appstream

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n9v2zxh7wgg8srwvrf1qmwjysi8yvww2-appstream-0.12.3
shrinking /nix/store/n9v2zxh7wgg8srwvrf1qmwjysi8yvww2-appstream-0.12.3/bin/appstreamcli
shrinking /nix/store/n9v2zxh7wgg8srwvrf1qmwjysi8yvww2-appstream-0.12.3/lib/libappstream.so.0.12.2
gzipping man pages under /nix/store/n9v2zxh7wgg8srwvrf1qmwjysi8yvww2-appstream-0.12.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n9v2zxh7wgg8srwvrf1qmwjysi8yvww2-appstream-0.12.3/lib  /nix/store/n9v2zxh7wgg8srwvrf1qmwjysi8yvww2-appstream-0.12.3/bin
patching script interpreter paths in /nix/store/n9v2zxh7wgg8srwvrf1qmwjysi8yvww2-appstream-0.12.3
checking for references to /build in /nix/store/n9v2zxh7wgg8srwvrf1qmwjysi8yvww2-appstream-0.12.3...
/nix/store/n9v2zxh7wgg8srwvrf1qmwjysi8yvww2-appstream-0.12.3
```
