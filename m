From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpx: init at 2.5.2
Date: Fri, 16 Mar 2018 17:13:09 +0000
Message-ID: <37150.c373782545@nixpkgs.nixlore.dev>
In-Reply-To: <37150@nixpkgs.nixlore.dev>
References: <37150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37150#issuecomment-373782545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37150&attempt_id=4dc26b82-7673-4deb-a4a8-2ec386db355f)

Attempted: gpx

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kvgfwq661w5x6ciszm69yi1g9srqydls-gpx-2.5.2
shrinking /nix/store/kvgfwq661w5x6ciszm69yi1g9srqydls-gpx-2.5.2/bin/gpx
shrinking /nix/store/kvgfwq661w5x6ciszm69yi1g9srqydls-gpx-2.5.2/bin/machines
shrinking /nix/store/kvgfwq661w5x6ciszm69yi1g9srqydls-gpx-2.5.2/bin/s3gdump
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvgfwq661w5x6ciszm69yi1g9srqydls-gpx-2.5.2/bin 
patching script interpreter paths in /nix/store/kvgfwq661w5x6ciszm69yi1g9srqydls-gpx-2.5.2
checking for references to /tmp/nix-build-gpx-2.5.2.drv-0 in /nix/store/kvgfwq661w5x6ciszm69yi1g9srqydls-gpx-2.5.2...
/nix/store/kvgfwq661w5x6ciszm69yi1g9srqydls-gpx-2.5.2
```
