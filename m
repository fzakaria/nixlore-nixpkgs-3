From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Auto update/libbsd
Date: Sat, 13 Oct 2018 23:29:27 +0000
Message-ID: <48344.c429583585@nixpkgs.nixlore.dev>
In-Reply-To: <48344@nixpkgs.nixlore.dev>
References: <48344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48344#issuecomment-429583585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48344&attempt_id=f2e35e64-88e4-4402-b9e3-24d77a8e9080)

Attempted: libbsd

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libbsd-0.9.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fqkq3is8wrbksaq3cq237kq50bn3fk6h-libbsd-0.9.1
shrinking /nix/store/fqkq3is8wrbksaq3cq237kq50bn3fk6h-libbsd-0.9.1/lib/libbsd.so.0.9.1
gzipping man pages under /nix/store/fqkq3is8wrbksaq3cq237kq50bn3fk6h-libbsd-0.9.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fqkq3is8wrbksaq3cq237kq50bn3fk6h-libbsd-0.9.1/lib
patching script interpreter paths in /nix/store/fqkq3is8wrbksaq3cq237kq50bn3fk6h-libbsd-0.9.1
checking for references to /build in /nix/store/fqkq3is8wrbksaq3cq237kq50bn3fk6h-libbsd-0.9.1...
/nix/store/fqkq3is8wrbksaq3cq237kq50bn3fk6h-libbsd-0.9.1
```
