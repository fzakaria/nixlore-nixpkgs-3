From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfilezilla: 0.12.2 -> 0.12.3
Date: Thu, 14 Jun 2018 11:54:40 +0000
Message-ID: <42001.c397268089@nixpkgs.nixlore.dev>
In-Reply-To: <42001@nixpkgs.nixlore.dev>
References: <42001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42001#issuecomment-397268089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42001&attempt_id=ac04007e-458e-4c61-8393-c5630a7ab5a9)

Attempted: libfilezilla

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libfilezilla-0.12.3/tests'
make[1]: Leaving directory '/build/libfilezilla-0.12.3/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lnachvvi16drxzbfhcn8qwq5y1b0zz7p-libfilezilla-0.12.3
shrinking /nix/store/lnachvvi16drxzbfhcn8qwq5y1b0zz7p-libfilezilla-0.12.3/lib/libfilezilla.so.0.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lnachvvi16drxzbfhcn8qwq5y1b0zz7p-libfilezilla-0.12.3/lib
patching script interpreter paths in /nix/store/lnachvvi16drxzbfhcn8qwq5y1b0zz7p-libfilezilla-0.12.3
checking for references to /build in /nix/store/lnachvvi16drxzbfhcn8qwq5y1b0zz7p-libfilezilla-0.12.3...
/nix/store/lnachvvi16drxzbfhcn8qwq5y1b0zz7p-libfilezilla-0.12.3
```
