From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/networking: fix routes and virtual tests
Date: Sun, 26 Aug 2018 12:38:27 +0000
Message-ID: <45649.c416036120@nixpkgs.nixlore.dev>
In-Reply-To: <45649@nixpkgs.nixlore.dev>
References: <45649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45649#issuecomment-416036120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45649&attempt_id=15fa6ed6-0b0b-456a-9ac0-2bbf32680abf)

Attempted: tests.networking.scripted.routes

Partial log (click to expand)
```
collecting coverage data
machine: running command: test -e /sys/kernel/debug/gcov
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 17.37s
cleaning up
killing machine (pid 596)
/nix/store/86q80cvx464d2d7inacvy92351ga82xa-vm-test-run-routes-Networking-Scripted
```
