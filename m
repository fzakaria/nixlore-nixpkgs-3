From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbolt: 0.9.2 -> 0.9.3
Date: Sat, 30 Jun 2018 17:33:34 +0000
Message-ID: <42743.c401555342@nixpkgs.nixlore.dev>
In-Reply-To: <42743@nixpkgs.nixlore.dev>
References: <42743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42743#issuecomment-401555342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42743&attempt_id=4f81613b-cd0b-4590-86e3-d88abf92aba9)

Attempted: thunderbolt

Partial log (click to expand)
```
shrinking /nix/store/cnk0a04i8b2ywrmhkbn86sqzvsh8zhw8-thunderbolt-0.9.3/bin/tbtadm
shrinking /nix/store/cnk0a04i8b2ywrmhkbn86sqzvsh8zhw8-thunderbolt-0.9.3/bin/tbtacl-write
gzipping man pages under /nix/store/cnk0a04i8b2ywrmhkbn86sqzvsh8zhw8-thunderbolt-0.9.3/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cnk0a04i8b2ywrmhkbn86sqzvsh8zhw8-thunderbolt-0.9.3/bin
patching script interpreter paths in /nix/store/cnk0a04i8b2ywrmhkbn86sqzvsh8zhw8-thunderbolt-0.9.3
/nix/store/cnk0a04i8b2ywrmhkbn86sqzvsh8zhw8-thunderbolt-0.9.3/bin/tbtxdomain: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/cnk0a04i8b2ywrmhkbn86sqzvsh8zhw8-thunderbolt-0.9.3/bin/tbtacl: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cnk0a04i8b2ywrmhkbn86sqzvsh8zhw8-thunderbolt-0.9.3...
/nix/store/cnk0a04i8b2ywrmhkbn86sqzvsh8zhw8-thunderbolt-0.9.3
```
