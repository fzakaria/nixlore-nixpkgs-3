From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/networking: fix routes and virtual tests
Date: Sun, 26 Aug 2018 12:38:06 +0000
Message-ID: <45649.c416036101@nixpkgs.nixlore.dev>
In-Reply-To: <45649@nixpkgs.nixlore.dev>
References: <45649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45649#issuecomment-416036101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45649&attempt_id=bfd83aca-f472-49b2-ad0c-a6b4e739b4aa)

Attempted: tests.networking.networkd.routes

Partial log (click to expand)
```
collecting coverage data
machine: running command: test -e /sys/kernel/debug/gcov
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 20.55s
cleaning up
killing machine (pid 630)
/nix/store/1yn1cijhqhc9gg22dq08daijwsdzly4s-vm-test-run-routes-Networking-Networkd
```
