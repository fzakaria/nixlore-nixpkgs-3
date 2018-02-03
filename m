From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.18 -> 2.42.0
Date: Sat, 03 Feb 2018 18:26:19 +0000
Message-ID: <34083.c362842541@nixpkgs.nixlore.dev>
In-Reply-To: <34083@nixpkgs.nixlore.dev>
References: <34083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34083#issuecomment-362842541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34083&attempt_id=none)

Partial log (click to expand)
```
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x307bgn27bnb8168kyygcnix399lskr9-librsvg-2.42.0/lib  /nix/store/x307bgn27bnb8168kyygcnix399lskr9-librsvg-2.42.0/bin 
patching script interpreter paths in /nix/store/x307bgn27bnb8168kyygcnix399lskr9-librsvg-2.42.0
checking for references to /tmp/nix-build-librsvg-2.42.0.drv-0 in /nix/store/x307bgn27bnb8168kyygcnix399lskr9-librsvg-2.42.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/434b12yjynmbsrks1idi2ln7x84m0b1n-librsvg-2.42.0-dev
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/434b12yjynmbsrks1idi2ln7x84m0b1n-librsvg-2.42.0-dev/lib 
patching script interpreter paths in /nix/store/434b12yjynmbsrks1idi2ln7x84m0b1n-librsvg-2.42.0-dev
checking for references to /tmp/nix-build-librsvg-2.42.0.drv-0 in /nix/store/434b12yjynmbsrks1idi2ln7x84m0b1n-librsvg-2.42.0-dev...
/nix/store/x307bgn27bnb8168kyygcnix399lskr9-librsvg-2.42.0
```
