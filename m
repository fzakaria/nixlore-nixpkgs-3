From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add `theme` option
Date: Wed, 04 Apr 2018 13:37:14 +0000
Message-ID: <36785.c378602433@nixpkgs.nixlore.dev>
In-Reply-To: <36785@nixpkgs.nixlore.dev>
References: <36785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36785#issuecomment-378602433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36785&attempt_id=478a78f5-7bb7-4a79-862c-c7c9b547024f)

Attempted: rofi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fl2bvqz8py85ii97ihmxp1kk2hsw5p9d-rofi-unwrapped-1.5.1
shrinking /nix/store/fl2bvqz8py85ii97ihmxp1kk2hsw5p9d-rofi-unwrapped-1.5.1/bin/rofi
gzipping man pages under /nix/store/fl2bvqz8py85ii97ihmxp1kk2hsw5p9d-rofi-unwrapped-1.5.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fl2bvqz8py85ii97ihmxp1kk2hsw5p9d-rofi-unwrapped-1.5.1/lib  /nix/store/fl2bvqz8py85ii97ihmxp1kk2hsw5p9d-rofi-unwrapped-1.5.1/bin
patching script interpreter paths in /nix/store/fl2bvqz8py85ii97ihmxp1kk2hsw5p9d-rofi-unwrapped-1.5.1
checking for references to /tmp/nix-build-rofi-unwrapped-1.5.1.drv-0 in /nix/store/fl2bvqz8py85ii97ihmxp1kk2hsw5p9d-rofi-unwrapped-1.5.1...
building path(s) ‘/nix/store/qfa2jadqqbqvqafcnsaf13nn4588rjl9-rofi-1.5.1’
/nix/store/qfa2jadqqbqvqafcnsaf13nn4588rjl9-rofi-1.5.1
```
