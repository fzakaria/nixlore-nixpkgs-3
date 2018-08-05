From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.8.9 -> 1.8.13
Date: Sun, 05 Aug 2018 17:20:37 +0000
Message-ID: <44487.c410534588@nixpkgs.nixlore.dev>
In-Reply-To: <44487@nixpkgs.nixlore.dev>
References: <44487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44487#issuecomment-410534588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44487&attempt_id=0e0def30-a715-4ba2-9e01-039e820b78e6)

Attempted: tests.haproxy

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 89.66s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/fw1yy9jy58fnvza2kxkd7flq1qpinr1s-vm-test-run-haproxy
```
