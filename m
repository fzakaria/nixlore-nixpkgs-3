From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/netdata: fix non-deterministic failure
Date: Sun, 26 Aug 2018 12:43:13 +0000
Message-ID: <45647.c416036373@nixpkgs.nixlore.dev>
In-Reply-To: <45647@nixpkgs.nixlore.dev>
References: <45647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45647#issuecomment-416036373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45647&attempt_id=3906d7f5-1c89-436a-a339-501c80b24918)

Attempted: tests.netdata

Partial log (click to expand)
```
netdata: exit status 1
syncing
netdata: running command: sync
netdata: exit status 0
test script finished in 26.25s
cleaning up
killing netdata (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zw4g1gx7hwrnm96qy6y29xxx2dcdi2j5-vm-test-run-netdata
```
