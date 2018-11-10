From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiawatha: 10.8.1 -> 10.8.3
Date: Sat, 10 Nov 2018 02:26:56 +0000
Message-ID: <50104.c437551276@nixpkgs.nixlore.dev>
In-Reply-To: <50104@nixpkgs.nixlore.dev>
References: <50104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50104#issuecomment-437551276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50104&attempt_id=2356b38c-1bf1-48d4-9038-1af4a8c5df8a)

Attempted: hiawatha

Partial log (click to expand)
```
shrinking /nix/store/jhjbfg8kbc15p6ilfpcsi61dgs7dxdzb-hiawatha-10.8.3/sbin/cgi-wrapper
shrinking /nix/store/jhjbfg8kbc15p6ilfpcsi61dgs7dxdzb-hiawatha-10.8.3/sbin/wigwam
shrinking /nix/store/jhjbfg8kbc15p6ilfpcsi61dgs7dxdzb-hiawatha-10.8.3/sbin/hiawatha
gzipping man pages under /nix/store/jhjbfg8kbc15p6ilfpcsi61dgs7dxdzb-hiawatha-10.8.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jhjbfg8kbc15p6ilfpcsi61dgs7dxdzb-hiawatha-10.8.3/bin  /nix/store/jhjbfg8kbc15p6ilfpcsi61dgs7dxdzb-hiawatha-10.8.3/sbin
patching script interpreter paths in /nix/store/jhjbfg8kbc15p6ilfpcsi61dgs7dxdzb-hiawatha-10.8.3
checking for references to /build in /nix/store/jhjbfg8kbc15p6ilfpcsi61dgs7dxdzb-hiawatha-10.8.3...
moving /nix/store/jhjbfg8kbc15p6ilfpcsi61dgs7dxdzb-hiawatha-10.8.3/sbin/* to /nix/store/jhjbfg8kbc15p6ilfpcsi61dgs7dxdzb-hiawatha-10.8.3/bin
/nix/store/jhjbfg8kbc15p6ilfpcsi61dgs7dxdzb-hiawatha-10.8.3
```
