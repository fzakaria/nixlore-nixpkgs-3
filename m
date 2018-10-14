From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.10 -> 1.5.11
Date: Sun, 14 Oct 2018 19:03:12 +0000
Message-ID: <48400.c429652618@nixpkgs.nixlore.dev>
In-Reply-To: <48400@nixpkgs.nixlore.dev>
References: <48400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48400#issuecomment-429652618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48400&attempt_id=f0947e29-0218-4250-9673-feca589e4a2e)

Attempted: tests.memcached

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 145.48s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/l6riz6bwgyhslfyfww6k3k7kya0mz2x0-vm-test-run-memcached
```
