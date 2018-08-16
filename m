From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcbind: 0.2.4 -> 1.2.5
Date: Thu, 16 Aug 2018 21:11:33 +0000
Message-ID: <45154.c413686173@nixpkgs.nixlore.dev>
In-Reply-To: <45154@nixpkgs.nixlore.dev>
References: <45154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45154#issuecomment-413686173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45154&attempt_id=b52f4681-a499-42d2-9c3e-21032a6558cd)

Attempted: rpcbind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6ss6b2qlj05j4px6sy7dirb825apf20r-rpcbind-1.2.5
shrinking /nix/store/6ss6b2qlj05j4px6sy7dirb825apf20r-rpcbind-1.2.5/sbin/rpcbind
shrinking /nix/store/6ss6b2qlj05j4px6sy7dirb825apf20r-rpcbind-1.2.5/bin/rpcinfo
gzipping man pages under /nix/store/6ss6b2qlj05j4px6sy7dirb825apf20r-rpcbind-1.2.5/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ss6b2qlj05j4px6sy7dirb825apf20r-rpcbind-1.2.5/bin  /nix/store/6ss6b2qlj05j4px6sy7dirb825apf20r-rpcbind-1.2.5/sbin
patching script interpreter paths in /nix/store/6ss6b2qlj05j4px6sy7dirb825apf20r-rpcbind-1.2.5
checking for references to /build in /nix/store/6ss6b2qlj05j4px6sy7dirb825apf20r-rpcbind-1.2.5...
moving /nix/store/6ss6b2qlj05j4px6sy7dirb825apf20r-rpcbind-1.2.5/sbin/* to /nix/store/6ss6b2qlj05j4px6sy7dirb825apf20r-rpcbind-1.2.5/bin
/nix/store/6ss6b2qlj05j4px6sy7dirb825apf20r-rpcbind-1.2.5
```
