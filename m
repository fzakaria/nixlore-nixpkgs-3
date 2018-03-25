From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgmanage 10.1.1
Date: Sun, 25 Mar 2018 13:47:15 +0000
Message-ID: <36452.c375971809@nixpkgs.nixlore.dev>
In-Reply-To: <36452@nixpkgs.nixlore.dev>
References: <36452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36452#issuecomment-375971809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36452&attempt_id=97b02400-80d4-4763-9f80-27dcdb2fe921)

Attempted: pgmanage

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yhhj9zykzds7frwp1a98f31cvkbbli6x-pgmanage-10.1.1
shrinking /nix/store/yhhj9zykzds7frwp1a98f31cvkbbli6x-pgmanage-10.1.1/sbin/pgmanage
gzipping man pages under /nix/store/yhhj9zykzds7frwp1a98f31cvkbbli6x-pgmanage-10.1.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yhhj9zykzds7frwp1a98f31cvkbbli6x-pgmanage-10.1.1/sbin
patching script interpreter paths in /nix/store/yhhj9zykzds7frwp1a98f31cvkbbli6x-pgmanage-10.1.1
checking for references to /build in /nix/store/yhhj9zykzds7frwp1a98f31cvkbbli6x-pgmanage-10.1.1...
moving /nix/store/yhhj9zykzds7frwp1a98f31cvkbbli6x-pgmanage-10.1.1/sbin/* to /nix/store/yhhj9zykzds7frwp1a98f31cvkbbli6x-pgmanage-10.1.1/bin
/nix/store/yhhj9zykzds7frwp1a98f31cvkbbli6x-pgmanage-10.1.1
```
