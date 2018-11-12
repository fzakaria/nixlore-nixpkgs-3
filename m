From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minixml: 2.9 -> 2.12
Date: Mon, 12 Nov 2018 22:44:03 +0000
Message-ID: <50288.c438054746@nixpkgs.nixlore.dev>
In-Reply-To: <50288@nixpkgs.nixlore.dev>
References: <50288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50288#issuecomment-438054746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50288&attempt_id=5cab831d-0ec7-4501-b494-394bca35ef0e)

Attempted: minixml

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9w2vn8a3jyavszlw29qphkh58a1rj6kq-mxml-2.12
shrinking /nix/store/9w2vn8a3jyavszlw29qphkh58a1rj6kq-mxml-2.12/bin/mxmldoc
shrinking /nix/store/9w2vn8a3jyavszlw29qphkh58a1rj6kq-mxml-2.12/lib/libmxml.so.1.6
gzipping man pages under /nix/store/9w2vn8a3jyavszlw29qphkh58a1rj6kq-mxml-2.12/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9w2vn8a3jyavszlw29qphkh58a1rj6kq-mxml-2.12/lib  /nix/store/9w2vn8a3jyavszlw29qphkh58a1rj6kq-mxml-2.12/bin
patching script interpreter paths in /nix/store/9w2vn8a3jyavszlw29qphkh58a1rj6kq-mxml-2.12
checking for references to /build in /nix/store/9w2vn8a3jyavszlw29qphkh58a1rj6kq-mxml-2.12...
/nix/store/9w2vn8a3jyavszlw29qphkh58a1rj6kq-mxml-2.12
```
