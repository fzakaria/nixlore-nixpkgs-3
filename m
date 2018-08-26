From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sun, 26 Aug 2018 23:39:48 +0000
Message-ID: <39329.c416081476@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416081476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39329&attempt_id=aea08644-8803-4204-81bd-bf6193666fd3)

Attempted: tests.initrd-network-ssh.unpredictable, tests.initrd-network-ssh.predictable

Partial log (click to expand)
```
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
building of '/nix/store/6qv2bhzr2jr9lqv9gapp9ziamjq72jvx-vm-test-run-initrd-network-sshpredictable.drv' timed out after 3600 seconds
error: build of '/nix/store/6qv2bhzr2jr9lqv9gapp9ziamjq72jvx-vm-test-run-initrd-network-sshpredictable.drv' failed
```
