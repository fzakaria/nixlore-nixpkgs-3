From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/iftop: fix non-deterministic failure
Date: Thu, 31 May 2018 11:22:34 +0000
Message-ID: <41309.c393499307@nixpkgs.nixlore.dev>
In-Reply-To: <41309@nixpkgs.nixlore.dev>
References: <41309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41309#issuecomment-393499307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41309&attempt_id=eae2407e-34c5-497c-b27d-effca8d1e8be)

Attempted: tests.iftop

Partial log (click to expand)
```
withIftop: running command: sync
withIftop: exit status 0
2 out of 2 tests succeeded
test script finished in 53.90s
cleaning up
killing withoutIftop (pid 668)
killing withIftop (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/i4g74ylg505gy96axxmafhcqrylzbn0y-vm-test-run-iftop
```
