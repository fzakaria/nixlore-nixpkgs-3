From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBC: 2.3.6 -> 2.3.7
Date: Thu, 16 Aug 2018 19:01:11 +0000
Message-ID: <45133.c413651003@nixpkgs.nixlore.dev>
In-Reply-To: <45133@nixpkgs.nixlore.dev>
References: <45133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45133#issuecomment-413651003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45133&attempt_id=4e633fa8-043f-4b02-9bc3-0bee547a4c0c)

Attempted: unixODBC

Partial log (click to expand)
```
shrinking /nix/store/y4mf71sd17ln83nclhq4yjm8sjaqr2rb-unixODBC-2.3.7/bin/odbcinst
shrinking /nix/store/y4mf71sd17ln83nclhq4yjm8sjaqr2rb-unixODBC-2.3.7/bin/odbc_config
shrinking /nix/store/y4mf71sd17ln83nclhq4yjm8sjaqr2rb-unixODBC-2.3.7/bin/iusql
shrinking /nix/store/y4mf71sd17ln83nclhq4yjm8sjaqr2rb-unixODBC-2.3.7/bin/dltest
shrinking /nix/store/y4mf71sd17ln83nclhq4yjm8sjaqr2rb-unixODBC-2.3.7/bin/slencheck
gzipping man pages under /nix/store/y4mf71sd17ln83nclhq4yjm8sjaqr2rb-unixODBC-2.3.7/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y4mf71sd17ln83nclhq4yjm8sjaqr2rb-unixODBC-2.3.7/lib  /nix/store/y4mf71sd17ln83nclhq4yjm8sjaqr2rb-unixODBC-2.3.7/bin
patching script interpreter paths in /nix/store/y4mf71sd17ln83nclhq4yjm8sjaqr2rb-unixODBC-2.3.7
checking for references to /build in /nix/store/y4mf71sd17ln83nclhq4yjm8sjaqr2rb-unixODBC-2.3.7...
```
