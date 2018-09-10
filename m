From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbsm: fix linux build
Date: Mon, 10 Sep 2018 11:19:18 +0000
Message-ID: <46475.c419879090@nixpkgs.nixlore.dev>
In-Reply-To: <46475@nixpkgs.nixlore.dev>
References: <46475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46475#issuecomment-419879090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46475&attempt_id=9af3df63-bef4-40ce-b982-53dee9539694)

Attempted: openbsm

Partial log (click to expand)
```
shrinking /nix/store/mm83y7h8j3751z75j8c0042z57cg6y62-openbsm-1.1/sbin/auditfilterd
shrinking /nix/store/mm83y7h8j3751z75j8c0042z57cg6y62-openbsm-1.1/lib/auditfilter_noop.so.0.0.0
shrinking /nix/store/mm83y7h8j3751z75j8c0042z57cg6y62-openbsm-1.1/lib/libbsm.so.0.0.0
gzipping man pages under /nix/store/mm83y7h8j3751z75j8c0042z57cg6y62-openbsm-1.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mm83y7h8j3751z75j8c0042z57cg6y62-openbsm-1.1/lib  /nix/store/mm83y7h8j3751z75j8c0042z57cg6y62-openbsm-1.1/sbin
patching script interpreter paths in /nix/store/mm83y7h8j3751z75j8c0042z57cg6y62-openbsm-1.1
checking for references to /build in /nix/store/mm83y7h8j3751z75j8c0042z57cg6y62-openbsm-1.1...
moving /nix/store/mm83y7h8j3751z75j8c0042z57cg6y62-openbsm-1.1/sbin/* to /nix/store/mm83y7h8j3751z75j8c0042z57cg6y62-openbsm-1.1/bin
/nix/store/mm83y7h8j3751z75j8c0042z57cg6y62-openbsm-1.1
```
