From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix vlan interface bring up on boot
Date: Mon, 13 Aug 2018 20:40:25 +0000
Message-ID: <44347.c412656369@nixpkgs.nixlore.dev>
In-Reply-To: <44347@nixpkgs.nixlore.dev>
References: <44347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44347#issuecomment-412656369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44347&attempt_id=24439e21-6dda-4737-8881-b072ef84de40)

Attempted: tests.networking.scripted.vlan

Partial log (click to expand)
```
client1: exit status 0
client2: running command: sync
client2: exit status 0
test script finished in 33.83s
cleaning up
killing client1 (pid 631)
killing client2 (pid 644)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/1i858pjg9gd26h0jdvyygmi1mqkyf2ny-vm-test-run-vlan-Networking-Scripted
```
