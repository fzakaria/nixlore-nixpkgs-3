From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mg: 20170828 -> 20171014
Date: Tue, 27 Feb 2018 15:25:16 +0000
Message-ID: <35865.c368915116@nixpkgs.nixlore.dev>
In-Reply-To: <35865@nixpkgs.nixlore.dev>
References: <35865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35865#issuecomment-368915116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35865&attempt_id=437569ad-26ca-4f28-95f7-8182ed98fc0c)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wj43g856p6igcns8gw3infsw9a2dd2a5-mg-20171014
shrinking /nix/store/wj43g856p6igcns8gw3infsw9a2dd2a5-mg-20171014/bin/mg
gzipping man pages under /nix/store/wj43g856p6igcns8gw3infsw9a2dd2a5-mg-20171014/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wj43g856p6igcns8gw3infsw9a2dd2a5-mg-20171014/bin 
patching script interpreter paths in /nix/store/wj43g856p6igcns8gw3infsw9a2dd2a5-mg-20171014
checking for references to /tmp/nix-build-mg-20171014.drv-0 in /nix/store/wj43g856p6igcns8gw3infsw9a2dd2a5-mg-20171014...
/nix/store/wj43g856p6igcns8gw3infsw9a2dd2a5-mg-20171014
```
