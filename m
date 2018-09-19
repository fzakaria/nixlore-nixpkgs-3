From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/containers-imperative: fix on i686
Date: Wed, 19 Sep 2018 06:43:43 +0000
Message-ID: <46874.c422675355@nixpkgs.nixlore.dev>
In-Reply-To: <46874@nixpkgs.nixlore.dev>
References: <46874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46874#issuecomment-422675355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46874&attempt_id=a17c79fa-675a-450a-9bb8-65d172c7bdcf)

Attempted: tests.containers-imperative

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 90.70s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/yd7nfvl8x9aidsm5kp835mlbj7y1j34s-vm-test-run-containers-imperative
```
