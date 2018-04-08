From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: init at 1.0.0
Date: Sun, 08 Apr 2018 07:43:24 +0000
Message-ID: <38602.c379528575@nixpkgs.nixlore.dev>
In-Reply-To: <38602@nixpkgs.nixlore.dev>
References: <38602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38602#issuecomment-379528575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38602&attempt_id=b4aa2933-4d59-4a2c-ab94-5b55693fc436)

Attempted: pspg

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash PREFIX=/nix/store/738n774a58a6bahs5srxlbi2b9yx1chk-pspg-1.0.0 PKG_CONFIG=/nix/store/378vwwffwdp4pir08mfd6iz3nmj4zf7w-pkg-config-0.29.2/bin/pkg-config
tools/install.sh bin pspg "/nix/store/738n774a58a6bahs5srxlbi2b9yx1chk-pspg-1.0.0/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/738n774a58a6bahs5srxlbi2b9yx1chk-pspg-1.0.0
shrinking /nix/store/738n774a58a6bahs5srxlbi2b9yx1chk-pspg-1.0.0/bin/pspg
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/738n774a58a6bahs5srxlbi2b9yx1chk-pspg-1.0.0/bin
patching script interpreter paths in /nix/store/738n774a58a6bahs5srxlbi2b9yx1chk-pspg-1.0.0
checking for references to /build in /nix/store/738n774a58a6bahs5srxlbi2b9yx1chk-pspg-1.0.0...
/nix/store/738n774a58a6bahs5srxlbi2b9yx1chk-pspg-1.0.0
```
