From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] light: 1.1.2 -> 1.2, use new udev support instead of setuid wrapper.
Date: Mon, 01 Oct 2018 06:47:57 +0000
Message-ID: <47554.c425805430@nixpkgs.nixlore.dev>
In-Reply-To: <47554@nixpkgs.nixlore.dev>
References: <47554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47554#issuecomment-425805430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47554&attempt_id=500b39a3-8958-4aab-9f52-7d0cdc353528)

Attempted: light

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dkcqb8rsxi7h2hv4biw193dhqqs02k2g-light-1.2
shrinking /nix/store/dkcqb8rsxi7h2hv4biw193dhqqs02k2g-light-1.2/bin/light
gzipping man pages under /nix/store/dkcqb8rsxi7h2hv4biw193dhqqs02k2g-light-1.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dkcqb8rsxi7h2hv4biw193dhqqs02k2g-light-1.2/lib  /nix/store/dkcqb8rsxi7h2hv4biw193dhqqs02k2g-light-1.2/bin
patching script interpreter paths in /nix/store/dkcqb8rsxi7h2hv4biw193dhqqs02k2g-light-1.2
checking for references to /build in /nix/store/dkcqb8rsxi7h2hv4biw193dhqqs02k2g-light-1.2...
/nix/store/dkcqb8rsxi7h2hv4biw193dhqqs02k2g-light-1.2
```
