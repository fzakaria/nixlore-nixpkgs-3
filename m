From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.10 -> 1.5.11
Date: Sun, 14 Oct 2018 19:41:15 +0000
Message-ID: <48400.c429655879@nixpkgs.nixlore.dev>
In-Reply-To: <48400@nixpkgs.nixlore.dev>
References: <48400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48400#issuecomment-429655879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48400&attempt_id=6830adb7-ed9c-40d4-9a93-74cac4ead3f8)

Attempted: tests.memcached

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 12.09s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/08bwwafd19cb7ljq66ciyv27i4369qnn-vm-test-run-memcached
```
