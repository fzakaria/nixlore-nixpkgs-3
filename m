From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack1: 0.124.1 -> 0.125.0
Date: Sat, 17 Mar 2018 01:20:30 +0000
Message-ID: <37203.c373883248@nixpkgs.nixlore.dev>
In-Reply-To: <37203@nixpkgs.nixlore.dev>
References: <37203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37203#issuecomment-373883248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37203&attempt_id=74c1d81e-55be-49ac-bb86-62c23e651b33)

Attempted: jack1

Partial log (click to expand)
```
shrinking /nix/store/h64aj4vry98w3pmdqbd1bqkhxnghbvgb-jack1-0.125.0/bin/jack_connect
shrinking /nix/store/h64aj4vry98w3pmdqbd1bqkhxnghbvgb-jack1-0.125.0/bin/jack_iodelay
shrinking /nix/store/h64aj4vry98w3pmdqbd1bqkhxnghbvgb-jack1-0.125.0/bin/jack_load_test
shrinking /nix/store/h64aj4vry98w3pmdqbd1bqkhxnghbvgb-jack1-0.125.0/bin/jack_freewheel
gzipping man pages under /nix/store/h64aj4vry98w3pmdqbd1bqkhxnghbvgb-jack1-0.125.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h64aj4vry98w3pmdqbd1bqkhxnghbvgb-jack1-0.125.0/lib64  /nix/store/h64aj4vry98w3pmdqbd1bqkhxnghbvgb-jack1-0.125.0/bin 
patching script interpreter paths in /nix/store/h64aj4vry98w3pmdqbd1bqkhxnghbvgb-jack1-0.125.0
checking for references to /tmp/nix-build-jack1-0.125.0.drv-0 in /nix/store/h64aj4vry98w3pmdqbd1bqkhxnghbvgb-jack1-0.125.0...
moving /nix/store/h64aj4vry98w3pmdqbd1bqkhxnghbvgb-jack1-0.125.0/lib64/* to /nix/store/h64aj4vry98w3pmdqbd1bqkhxnghbvgb-jack1-0.125.0/lib
```
