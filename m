From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickserve: init at 2018
Date: Mon, 08 Oct 2018 23:28:08 +0000
Message-ID: <48083.c428010880@nixpkgs.nixlore.dev>
In-Reply-To: <48083@nixpkgs.nixlore.dev>
References: <48083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48083#issuecomment-428010880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48083&attempt_id=81d53ba7-0211-48cd-8a89-b4514bdb7f49)

Attempted: quickserve

Partial log (click to expand)
```
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cbhrnar9a07xlx599l1y6b0xlgssiznw-python3.6-threaded_servers/lib
patching script interpreter paths in /nix/store/cbhrnar9a07xlx599l1y6b0xlgssiznw-python3.6-threaded_servers
checking for references to /build in /nix/store/cbhrnar9a07xlx599l1y6b0xlgssiznw-python3.6-threaded_servers...
building '/nix/store/gr639zpw3plb4nwpfn12wpz7yqlrvrfh-python3-3.6.6-env.drv'...
created 240 symlinks in user environment
building '/nix/store/lx8hiy2x4mlwbw83kfydm8lzxgx0kg26-quickserve.drv'...
building '/nix/store/n64gr6b1rzxnnjnbiaigs3xx3lhi8a3d-quickserve.drv'...
building
/nix/store/3l3fgkf5kv61d3pr2wlxzydwaysjwq8x-quickserve
```
