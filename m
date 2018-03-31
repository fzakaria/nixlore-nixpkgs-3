From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.36 -> 2.37
Date: Sat, 31 Mar 2018 23:27:54 +0000
Message-ID: <38267.c377730749@nixpkgs.nixlore.dev>
In-Reply-To: <38267@nixpkgs.nixlore.dev>
References: <38267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38267#issuecomment-377730749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38267&attempt_id=c426cba3-100b-4f39-86eb-93cb383be0a6)

Attempted: chromedriver

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z1h08azp3xdik94is0g2m2y5pvdfy4fc-chromedriver-2.37
shrinking /nix/store/z1h08azp3xdik94is0g2m2y5pvdfy4fc-chromedriver-2.37/bin/.chromedriver-wrapped
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z1h08azp3xdik94is0g2m2y5pvdfy4fc-chromedriver-2.37/bin
patching script interpreter paths in /nix/store/z1h08azp3xdik94is0g2m2y5pvdfy4fc-chromedriver-2.37
checking for references to /build in /nix/store/z1h08azp3xdik94is0g2m2y5pvdfy4fc-chromedriver-2.37...
/nix/store/z1h08azp3xdik94is0g2m2y5pvdfy4fc-chromedriver-2.37
```
