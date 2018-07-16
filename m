From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_3: 5.3.4 -> 5.3.5
Date: Mon, 16 Jul 2018 21:28:15 +0000
Message-ID: <43643.c405387704@nixpkgs.nixlore.dev>
In-Reply-To: <43643@nixpkgs.nixlore.dev>
References: <43643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43643#issuecomment-405387704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43643&attempt_id=3933cdb9-ed01-40f6-bdbc-fb255265905e)

Attempted: lua5_3

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x495ivrikhawyc93i3v0s19z5mjnxbgh-lua-5.3.5
shrinking /nix/store/x495ivrikhawyc93i3v0s19z5mjnxbgh-lua-5.3.5/lib/liblua.so.5.3.5
shrinking /nix/store/x495ivrikhawyc93i3v0s19z5mjnxbgh-lua-5.3.5/bin/luac
shrinking /nix/store/x495ivrikhawyc93i3v0s19z5mjnxbgh-lua-5.3.5/bin/lua
gzipping man pages under /nix/store/x495ivrikhawyc93i3v0s19z5mjnxbgh-lua-5.3.5/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x495ivrikhawyc93i3v0s19z5mjnxbgh-lua-5.3.5/lib  /nix/store/x495ivrikhawyc93i3v0s19z5mjnxbgh-lua-5.3.5/bin
patching script interpreter paths in /nix/store/x495ivrikhawyc93i3v0s19z5mjnxbgh-lua-5.3.5
checking for references to /build in /nix/store/x495ivrikhawyc93i3v0s19z5mjnxbgh-lua-5.3.5...
/nix/store/x495ivrikhawyc93i3v0s19z5mjnxbgh-lua-5.3.5
```
