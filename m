From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compactor: 0.11.0 -> 0.11.1
Date: Mon, 24 Sep 2018 16:42:51 +0000
Message-ID: <47271.c424042909@nixpkgs.nixlore.dev>
In-Reply-To: <47271@nixpkgs.nixlore.dev>
References: <47271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47271#issuecomment-424042909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47271&attempt_id=5891c129-4db3-4e7e-8c9d-609c3f4125db)

Attempted: compactor

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rjjgy7hj1bks5712vzmw8film9f0nvyj-compactor-0.11.1
shrinking /nix/store/rjjgy7hj1bks5712vzmw8film9f0nvyj-compactor-0.11.1/bin/inspector
shrinking /nix/store/rjjgy7hj1bks5712vzmw8film9f0nvyj-compactor-0.11.1/bin/compactor
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rjjgy7hj1bks5712vzmw8film9f0nvyj-compactor-0.11.1/bin
patching script interpreter paths in /nix/store/rjjgy7hj1bks5712vzmw8film9f0nvyj-compactor-0.11.1
checking for references to /build in /nix/store/rjjgy7hj1bks5712vzmw8film9f0nvyj-compactor-0.11.1...
/nix/store/rjjgy7hj1bks5712vzmw8film9f0nvyj-compactor-0.11.1
```
