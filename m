From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yokadi: init at 1.1.1
Date: Tue, 13 Feb 2018 08:41:45 +0000
Message-ID: <34900.c365188830@nixpkgs.nixlore.dev>
In-Reply-To: <34900@nixpkgs.nixlore.dev>
References: <34900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34900#issuecomment-365188830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34900&attempt_id=a382fbf6-92fa-449d-9548-59cd35c1a3be)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r1485c9h8ywks318a6nwnhnhvkrkscsl-yokadi-1.1.1
gzipping man pages under /nix/store/r1485c9h8ywks318a6nwnhnhvkrkscsl-yokadi-1.1.1/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1485c9h8ywks318a6nwnhnhvkrkscsl-yokadi-1.1.1/lib  /nix/store/r1485c9h8ywks318a6nwnhnhvkrkscsl-yokadi-1.1.1/bin
patching script interpreter paths in /nix/store/r1485c9h8ywks318a6nwnhnhvkrkscsl-yokadi-1.1.1
checking for references to /build in /nix/store/r1485c9h8ywks318a6nwnhnhvkrkscsl-yokadi-1.1.1...
wrapping `/nix/store/r1485c9h8ywks318a6nwnhnhvkrkscsl-yokadi-1.1.1/bin/yokadi'...
wrapping `/nix/store/r1485c9h8ywks318a6nwnhnhvkrkscsl-yokadi-1.1.1/bin/yokadid'...
/nix/store/r1485c9h8ywks318a6nwnhnhvkrkscsl-yokadi-1.1.1
```
