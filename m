From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Grafana: secrets outside of the nix store + smtp
Date: Thu, 20 Sep 2018 22:15:13 +0000
Message-ID: <47070.c423351678@nixpkgs.nixlore.dev>
In-Reply-To: <47070@nixpkgs.nixlore.dev>
References: <47070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47070#issuecomment-423351678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47070&attempt_id=d8772521-6404-4107-a004-cc9e06089e32)

Attempted: tests.grafana

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 164.54s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/hij1npl6w933l1w1zl5gpkak5gi3w9hr-vm-test-run-grafana
```
