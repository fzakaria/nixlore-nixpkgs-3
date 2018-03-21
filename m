From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBC: 2.3.5 -> 2.3.6
Date: Wed, 21 Mar 2018 11:34:32 +0000
Message-ID: <37551.c374908212@nixpkgs.nixlore.dev>
In-Reply-To: <37551@nixpkgs.nixlore.dev>
References: <37551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37551#issuecomment-374908212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37551&attempt_id=098af4c8-c6bf-4394-81a8-b003e247d1bf)

Attempted: unixODBC

Partial log (click to expand)
```
mkdir: cannot create directory '/etc/ODBCDataSources': Permission denied
make[2]: [Makefile:952: install-data-am] Error 1 (ignored)
cp unixodbc_conf.h /nix/store/y3yrhk9dybghf48ghcac59pz4a812pcx-unixODBC-2.3.6/include/unixodbc_conf.h
make[2]: Leaving directory '/private/tmp/nix-build-unixODBC-2.3.6.drv-0/unixODBC-2.3.6'
make[1]: Leaving directory '/private/tmp/nix-build-unixODBC-2.3.6.drv-0/unixODBC-2.3.6'
post-installation fixup
gzipping man pages under /nix/store/y3yrhk9dybghf48ghcac59pz4a812pcx-unixODBC-2.3.6/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y3yrhk9dybghf48ghcac59pz4a812pcx-unixODBC-2.3.6/lib  /nix/store/y3yrhk9dybghf48ghcac59pz4a812pcx-unixODBC-2.3.6/bin
patching script interpreter paths in /nix/store/y3yrhk9dybghf48ghcac59pz4a812pcx-unixODBC-2.3.6
```
