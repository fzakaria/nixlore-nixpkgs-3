From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.9.0 -> 1.10.0
Date: Sat, 04 Aug 2018 22:02:57 +0000
Message-ID: <44472.c410480767@nixpkgs.nixlore.dev>
In-Reply-To: <44472@nixpkgs.nixlore.dev>
References: <44472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44472#issuecomment-410480767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44472&attempt_id=493fdf3e-6cb1-47f0-b66f-c577de6579e1)

Attempted: tests.netdata

Partial log (click to expand)
```
netdata: exit status 1
syncing
netdata: running command: sync
netdata: exit status 0
test script finished in 27.61s
cleaning up
killing netdata (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/jp6fdphy17g0dda4rrrx15k7af602jbg-vm-test-run-netdata
```
