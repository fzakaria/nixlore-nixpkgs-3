From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidoc: 3.10.1.1212 -> 3.10.4.1218
Date: Tue, 19 Jun 2018 15:21:53 +0000
Message-ID: <42243.c398438746@nixpkgs.nixlore.dev>
In-Reply-To: <42243@nixpkgs.nixlore.dev>
References: <42243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42243#issuecomment-398438746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42243&attempt_id=3ed1bc08-945e-4cd0-8fe9-3d57727b0029)

Attempted: libdigidoc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hs2bbmggp4mx6vqalajhqkfw2id5xlcz-libdigidoc-3.10.4.1218
shrinking /nix/store/hs2bbmggp4mx6vqalajhqkfw2id5xlcz-libdigidoc-3.10.4.1218/bin/cdigidoc
shrinking /nix/store/hs2bbmggp4mx6vqalajhqkfw2id5xlcz-libdigidoc-3.10.4.1218/lib/libdigidoc.so...
gzipping man pages under /nix/store/hs2bbmggp4mx6vqalajhqkfw2id5xlcz-libdigidoc-3.10.4.1218/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hs2bbmggp4mx6vqalajhqkfw2id5xlcz-libdigidoc-3.10.4.1218/lib  /nix/store/hs2bbmggp4mx6vqalajhqkfw2id5xlcz-libdigidoc-3.10.4.1218/bin
patching script interpreter paths in /nix/store/hs2bbmggp4mx6vqalajhqkfw2id5xlcz-libdigidoc-3.10.4.1218
checking for references to /build in /nix/store/hs2bbmggp4mx6vqalajhqkfw2id5xlcz-libdigidoc-3.10.4.1218...
/nix/store/hs2bbmggp4mx6vqalajhqkfw2id5xlcz-libdigidoc-3.10.4.1218
```
