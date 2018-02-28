From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBC: 2.3.4 -> 2.3.5
Date: Wed, 28 Feb 2018 05:01:21 +0000
Message-ID: <36078.c369122336@nixpkgs.nixlore.dev>
In-Reply-To: <36078@nixpkgs.nixlore.dev>
References: <36078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36078#issuecomment-369122336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36078&attempt_id=a7998467-5422-44e0-b687-5c0246a6cd39)

Partial log (click to expand)
```
mkdir: cannot create directory '/etc/ODBCDataSources': Permission denied
make[2]: [Makefile:891: install-data-am] Error 1 (ignored)
cp unixodbc_conf.h /nix/store/wcknlmplfbx2xk4v4s8wj4jp026y4ji9-unixODBC-2.3.5/include/unixodbc_conf.h
make[2]: Leaving directory '/private/tmp/nix-build-unixODBC-2.3.5.drv-0/unixODBC-2.3.5'
make[1]: Leaving directory '/private/tmp/nix-build-unixODBC-2.3.5.drv-0/unixODBC-2.3.5'
post-installation fixup
gzipping man pages under /nix/store/wcknlmplfbx2xk4v4s8wj4jp026y4ji9-unixODBC-2.3.5/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wcknlmplfbx2xk4v4s8wj4jp026y4ji9-unixODBC-2.3.5/lib  /nix/store/wcknlmplfbx2xk4v4s8wj4jp026y4ji9-unixODBC-2.3.5/bin
patching script interpreter paths in /nix/store/wcknlmplfbx2xk4v4s8wj4jp026y4ji9-unixODBC-2.3.5
```
