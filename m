From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.2.1 -> 3.2.2
Date: Tue, 23 Oct 2018 18:10:23 +0000
Message-ID: <48904.c432358573@nixpkgs.nixlore.dev>
In-Reply-To: <48904@nixpkgs.nixlore.dev>
References: <48904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48904#issuecomment-432358573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48904&attempt_id=5bdae620-9c91-4f5d-8a72-821dbc43f410)

Attempted: shairport-sync

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6bg8kq6ajbg8j8h2j4yvci3kh7p883vv-shairport-sync-3.2.2
shrinking /nix/store/6bg8kq6ajbg8j8h2j4yvci3kh7p883vv-shairport-sync-3.2.2/bin/shairport-sync
gzipping man pages under /nix/store/6bg8kq6ajbg8j8h2j4yvci3kh7p883vv-shairport-sync-3.2.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6bg8kq6ajbg8j8h2j4yvci3kh7p883vv-shairport-sync-3.2.2/bin
patching script interpreter paths in /nix/store/6bg8kq6ajbg8j8h2j4yvci3kh7p883vv-shairport-sync-3.2.2
checking for references to /build in /nix/store/6bg8kq6ajbg8j8h2j4yvci3kh7p883vv-shairport-sync-3.2.2...
/nix/store/6bg8kq6ajbg8j8h2j4yvci3kh7p883vv-shairport-sync-3.2.2
```
