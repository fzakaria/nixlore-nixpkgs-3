From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.6p1 -> 7.7p1
Date: Wed, 23 May 2018 13:23:35 +0000
Message-ID: <40967.c391344823@nixpkgs.nixlore.dev>
In-Reply-To: <40967@nixpkgs.nixlore.dev>
References: <40967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40967#issuecomment-391344823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40967&attempt_id=3aeec088-c6e4-44ab-b97f-23795a20b7fb)

Attempted: tests.nix-ssh-serve, tests.openssh, tests.initrd-network-ssh

The following builds were skipped because they don't evaluate on aarch64-linux: tests.ssh-keys

Partial log (click to expand)
```
test script finished in 32.97s
cleaning up
killing client (pid 627)
killing server (pid 640)
killing server_lazy (pid 653)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/268fwyz5i2aqs5n0cqq3j788ksszv9n9-vm-test-run-nix-ssh-serve
/nix/store/ddqxbzggbs0hklishniz4ljp50c6pyji-vm-test-run-openssh
/nix/store/hrrsdkdg4ny4h040pds8wl2p2rl1i1pk-vm-test-run-initrd-network-ssh
```
