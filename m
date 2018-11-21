From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: create missing /etc/netdata
Date: Wed, 21 Nov 2018 23:43:44 +0000
Message-ID: <50899.c440851719@nixpkgs.nixlore.dev>
In-Reply-To: <50899@nixpkgs.nixlore.dev>
References: <50899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50899#issuecomment-440851719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50899&attempt_id=e0e1059d-231a-4abc-90c7-a1c426f7823d)

Attempted: nixosTests.netdata

Partial log (click to expand)
```
netdata: exit status 1
syncing
netdata: running command: sync
netdata: exit status 0
test script finished in 18.23s
cleaning up
killing netdata (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/32rd6p4nbh0wjlhqahilgsq4hlfa4593-vm-test-run-netdata
```
