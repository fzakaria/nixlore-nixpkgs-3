From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivemount: 0.8.7 -> 0.8.9
Date: Fri, 16 Mar 2018 03:01:10 +0000
Message-ID: <37155.c373589087@nixpkgs.nixlore.dev>
In-Reply-To: <37155@nixpkgs.nixlore.dev>
References: <37155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37155#issuecomment-373589087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37155&attempt_id=f6fbed05-50c9-49ba-8d78-22b0cf7fc942)

Attempted: archivemount

Partial log (click to expand)
```
make[1]: Leaving directory '/build/archivemount-0.8.9'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0qfrviyvm27fkmfzlfv2fxlii8p3xp8l-archivemount-0.8.9
shrinking /nix/store/0qfrviyvm27fkmfzlfv2fxlii8p3xp8l-archivemount-0.8.9/bin/archivemount
gzipping man pages under /nix/store/0qfrviyvm27fkmfzlfv2fxlii8p3xp8l-archivemount-0.8.9/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qfrviyvm27fkmfzlfv2fxlii8p3xp8l-archivemount-0.8.9/bin
patching script interpreter paths in /nix/store/0qfrviyvm27fkmfzlfv2fxlii8p3xp8l-archivemount-0.8.9
checking for references to /build in /nix/store/0qfrviyvm27fkmfzlfv2fxlii8p3xp8l-archivemount-0.8.9...
/nix/store/0qfrviyvm27fkmfzlfv2fxlii8p3xp8l-archivemount-0.8.9
```
