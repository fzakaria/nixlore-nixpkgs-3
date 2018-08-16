From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: 4.6.1 -> 4.6.2
Date: Thu, 16 Aug 2018 19:47:23 +0000
Message-ID: <45135.c413663328@nixpkgs.nixlore.dev>
In-Reply-To: <45135@nixpkgs.nixlore.dev>
References: <45135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45135#issuecomment-413663328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45135&attempt_id=97987954-c94b-45d5-93a8-a965e97a71d2)

Attempted: sleuthkit

Partial log (click to expand)
```
gzipping man pages under /nix/store/fflnm822mbpar4kr258wq71dplm9355k-sleuthkit-4.6.2/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fflnm822mbpar4kr258wq71dplm9355k-sleuthkit-4.6.2/lib  /nix/store/fflnm822mbpar4kr258wq71dplm9355k-sleuthkit-4.6.2/bin
patching script interpreter paths in /nix/store/fflnm822mbpar4kr258wq71dplm9355k-sleuthkit-4.6.2
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/fflnm822mbpar4kr258wq71dplm9355k-sleuthkit-4.6.2...
/nix/store/fflnm822mbpar4kr258wq71dplm9355k-sleuthkit-4.6.2
```
