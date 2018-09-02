From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix vlan interface bring up on boot
Date: Sun, 02 Sep 2018 01:28:04 +0000
Message-ID: <44347.c417898462@nixpkgs.nixlore.dev>
In-Reply-To: <44347@nixpkgs.nixlore.dev>
References: <44347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44347#issuecomment-417898462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44347&attempt_id=4bd418b1-1cb8-4a0e-96af-d2bc49f6ab21)

Attempted: tests.networking.scripted.vlan

Partial log (click to expand)
```
client2: exit status 0
client1: running command: sync
client1: exit status 0
test script finished in 22.68s
cleaning up
killing client2 (pid 631)
killing client1 (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3bmdbfzgzjxsp0vrhng2wk74l5bkmkdh-vm-test-run-vlan-Networking-Scripted
```
