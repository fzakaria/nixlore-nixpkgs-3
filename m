From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdigidoc: 3.10.1.1212 -> 3.10.4, libdigidocpp: 3.13.3.1365 -> 3.13.6, remove qdigidoc
Date: Thu, 21 Jun 2018 09:28:38 +0000
Message-ID: <42321.c399037772@nixpkgs.nixlore.dev>
In-Reply-To: <42321@nixpkgs.nixlore.dev>
References: <42321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42321#issuecomment-399037772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42321&attempt_id=19420dab-f33c-4ca6-ac37-e94096b246c2)

Attempted: libdigidocpp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l7xailx5m5nz4drfv6lmjprdh1ig2h7y-libdigidocpp-3.13.6
shrinking /nix/store/l7xailx5m5nz4drfv6lmjprdh1ig2h7y-libdigidocpp-3.13.6/bin/digidoc-tool
shrinking /nix/store/l7xailx5m5nz4drfv6lmjprdh1ig2h7y-libdigidocpp-3.13.6/lib/libdigidocpp.so.3.13.6
gzipping man pages under /nix/store/l7xailx5m5nz4drfv6lmjprdh1ig2h7y-libdigidocpp-3.13.6/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7xailx5m5nz4drfv6lmjprdh1ig2h7y-libdigidocpp-3.13.6/lib  /nix/store/l7xailx5m5nz4drfv6lmjprdh1ig2h7y-libdigidocpp-3.13.6/bin
patching script interpreter paths in /nix/store/l7xailx5m5nz4drfv6lmjprdh1ig2h7y-libdigidocpp-3.13.6
checking for references to /build in /nix/store/l7xailx5m5nz4drfv6lmjprdh1ig2h7y-libdigidocpp-3.13.6...
/nix/store/l7xailx5m5nz4drfv6lmjprdh1ig2h7y-libdigidocpp-3.13.6
```
