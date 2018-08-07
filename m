From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Tue, 07 Aug 2018 18:36:40 +0000
Message-ID: <44632.c411158173@nixpkgs.nixlore.dev>
In-Reply-To: <44632@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#issuecomment-411158173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44632&attempt_id=0e803f0b-4275-49b8-babe-9bef07d38ad1)

Attempted: putty

Partial log (click to expand)
```
shrinking /nix/store/767rqz9lqcriyl53k6j5q4gi6amqnc1y-putty-0.70/bin/puttygen
shrinking /nix/store/767rqz9lqcriyl53k6j5q4gi6amqnc1y-putty-0.70/bin/psftp
shrinking /nix/store/767rqz9lqcriyl53k6j5q4gi6amqnc1y-putty-0.70/bin/pscp
shrinking /nix/store/767rqz9lqcriyl53k6j5q4gi6amqnc1y-putty-0.70/bin/plink
gzipping man pages under /nix/store/767rqz9lqcriyl53k6j5q4gi6amqnc1y-putty-0.70/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/767rqz9lqcriyl53k6j5q4gi6amqnc1y-putty-0.70/bin
patching script interpreter paths in /nix/store/767rqz9lqcriyl53k6j5q4gi6amqnc1y-putty-0.70
checking for references to /build in /nix/store/767rqz9lqcriyl53k6j5q4gi6amqnc1y-putty-0.70...
/nix/store/767rqz9lqcriyl53k6j5q4gi6amqnc1y-putty-0.70
```
