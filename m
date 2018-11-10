From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstat: 0.04.04 -> 0.04.05
Date: Sat, 10 Nov 2018 05:30:11 +0000
Message-ID: <50125.c437559910@nixpkgs.nixlore.dev>
In-Reply-To: <50125@nixpkgs.nixlore.dev>
References: <50125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50125#issuecomment-437559910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50125&attempt_id=19209247-8d3c-4c12-bf27-498a34fb1be3)

Attempted: eventstat

Partial log (click to expand)
```
cp eventstat.8.gz /nix/store/zr56q8872a7wqg9k273sb1a857nv21ia-eventstat-0.04.05/usr/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zr56q8872a7wqg9k273sb1a857nv21ia-eventstat-0.04.05
shrinking /nix/store/zr56q8872a7wqg9k273sb1a857nv21ia-eventstat-0.04.05/bin/eventstat
gzipping man pages under /nix/store/zr56q8872a7wqg9k273sb1a857nv21ia-eventstat-0.04.05/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zr56q8872a7wqg9k273sb1a857nv21ia-eventstat-0.04.05/bin
patching script interpreter paths in /nix/store/zr56q8872a7wqg9k273sb1a857nv21ia-eventstat-0.04.05
checking for references to /build in /nix/store/zr56q8872a7wqg9k273sb1a857nv21ia-eventstat-0.04.05...
/nix/store/zr56q8872a7wqg9k273sb1a857nv21ia-eventstat-0.04.05
```
