From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: Introduce several tweaks to systemd-nspawn from upstream systemd
Date: Wed, 31 Oct 2018 14:32:53 +0000
Message-ID: <48771.c434709848@nixpkgs.nixlore.dev>
In-Reply-To: <48771@nixpkgs.nixlore.dev>
References: <48771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48771#issuecomment-434709848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48771&attempt_id=74590124-74fb-44bd-a25f-4b4669f68dfb)

Attempted: tests.containers-imperative, tests.containers-tmpfs

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
test script finished in 33.49s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/q3qz8y6kmb71k93yfn1rp23wjjgc80bl-vm-test-run-containers-imperative
/nix/store/yai1q0ns4haaarwqwv0gdfvjl5ay8m21-vm-test-run-containers-tmpfs
```
