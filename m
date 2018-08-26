From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/netdata: fix non-deterministic failure
Date: Sun, 26 Aug 2018 12:43:04 +0000
Message-ID: <45647.c416036365@nixpkgs.nixlore.dev>
In-Reply-To: <45647@nixpkgs.nixlore.dev>
References: <45647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45647#issuecomment-416036365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45647&attempt_id=862583d6-9546-495a-946b-b3f6ea5f74fc)

Attempted: tests.netdata

Partial log (click to expand)
```
netdata: exit status 1
syncing
netdata: running command: sync
netdata: exit status 0
test script finished in 25.66s
cleaning up
killing netdata (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3yppr81p7lxajxklpi9d7lg90zz2kxld-vm-test-run-netdata
```
