From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] di: 4.44 -> 4.45
Date: Wed, 11 Apr 2018 08:55:52 +0000
Message-ID: <38741.c380378884@nixpkgs.nixlore.dev>
In-Reply-To: <38741@nixpkgs.nixlore.dev>
References: <38741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38741#issuecomment-380378884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38741&attempt_id=7f04a037-fff0-46d8-8108-94f25bedec22)

Attempted: di

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-di-4.45.drv-0/di-4.45'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lywps7y61srkjdi9pr5dv5dwjz8290mk-di-4.45
shrinking /nix/store/lywps7y61srkjdi9pr5dv5dwjz8290mk-di-4.45/bin/di
gzipping man pages under /nix/store/lywps7y61srkjdi9pr5dv5dwjz8290mk-di-4.45/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lywps7y61srkjdi9pr5dv5dwjz8290mk-di-4.45/bin
patching script interpreter paths in /nix/store/lywps7y61srkjdi9pr5dv5dwjz8290mk-di-4.45
checking for references to /tmp/nix-build-di-4.45.drv-0 in /nix/store/lywps7y61srkjdi9pr5dv5dwjz8290mk-di-4.45...
/nix/store/lywps7y61srkjdi9pr5dv5dwjz8290mk-di-4.45
```
