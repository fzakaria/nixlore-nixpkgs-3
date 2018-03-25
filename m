From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpointerbarrier: 17.10 -> 17.11
Date: Sun, 25 Mar 2018 06:42:27 +0000
Message-ID: <37648.c375949245@nixpkgs.nixlore.dev>
In-Reply-To: <37648@nixpkgs.nixlore.dev>
References: <37648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37648#issuecomment-375949245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37648&attempt_id=bb63cb90-727a-4d54-8e80-6f58c2e8c89b)

Attempted: xpointerbarrier

Partial log (click to expand)
```
install -m 644 man1/xpointerbarrier.1 /nix/store/kqzh75mnkskaghn3rvwygxz9lfhxzj6s-xpointerbarrier-17.11/share/man/man1/xpointerbarrier.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kqzh75mnkskaghn3rvwygxz9lfhxzj6s-xpointerbarrier-17.11
shrinking /nix/store/kqzh75mnkskaghn3rvwygxz9lfhxzj6s-xpointerbarrier-17.11/bin/xpointerbarrier
gzipping man pages under /nix/store/kqzh75mnkskaghn3rvwygxz9lfhxzj6s-xpointerbarrier-17.11/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kqzh75mnkskaghn3rvwygxz9lfhxzj6s-xpointerbarrier-17.11/bin
patching script interpreter paths in /nix/store/kqzh75mnkskaghn3rvwygxz9lfhxzj6s-xpointerbarrier-17.11
checking for references to /build in /nix/store/kqzh75mnkskaghn3rvwygxz9lfhxzj6s-xpointerbarrier-17.11...
/nix/store/kqzh75mnkskaghn3rvwygxz9lfhxzj6s-xpointerbarrier-17.11
```
