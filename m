From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd 238: bump revision for upstream bugfixes
Date: Thu, 05 Apr 2018 16:36:08 +0000
Message-ID: <38475.c378998275@nixpkgs.nixlore.dev>
In-Reply-To: <38475@nixpkgs.nixlore.dev>
References: <38475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38475#issuecomment-378998275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38475&attempt_id=adadb8fd-9d03-485b-ad0f-a82796f10e50)

Attempted: systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/ab7jy5lkysvm125wx8imhrila6zym615-systemd-238-man/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ab7jy5lkysvm125wx8imhrila6zym615-systemd-238-man
checking for references to /build in /nix/store/ab7jy5lkysvm125wx8imhrila6zym615-systemd-238-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/wwplji4j5bzl6j66pzlmqvprzcvdysga-systemd-238-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wwplji4j5bzl6j66pzlmqvprzcvdysga-systemd-238-dev/lib
patching script interpreter paths in /nix/store/wwplji4j5bzl6j66pzlmqvprzcvdysga-systemd-238-dev
checking for references to /build in /nix/store/wwplji4j5bzl6j66pzlmqvprzcvdysga-systemd-238-dev...
/nix/store/97qp4f9vpqckbn1nwrx2i8b2hm7dn4nb-systemd-238
```
