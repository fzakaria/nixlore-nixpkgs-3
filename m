From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-utils: 2.1.1 -> 2.3.2, integrate libnfsidmap
Date: Thu, 30 Aug 2018 18:47:37 +0000
Message-ID: <45748.c417427018@nixpkgs.nixlore.dev>
In-Reply-To: <45748@nixpkgs.nixlore.dev>
References: <45748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45748#issuecomment-417427018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45748&attempt_id=13df71dc-b7bf-41ca-951c-bf6a79a1b8fa)

Attempted: tests.nfs3

Partial log (click to expand)
```
syncing
client2: running command: sync
client2: exit status 0
test script finished in 281.51s
cleaning up
killing server (pid 728)
killing client2 (pid 666)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/wcgdc9hlqyf1arj20aq4sxpnqgavv1m4-vm-test-run-nfs
```
