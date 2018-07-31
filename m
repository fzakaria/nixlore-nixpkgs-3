From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Tue, 31 Jul 2018 23:13:17 +0000
Message-ID: <44276.c409397638@nixpkgs.nixlore.dev>
In-Reply-To: <44276@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#issuecomment-409397638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44276&attempt_id=d9c4cf66-3f82-4125-9ce7-698687f2d781)

Attempted: tests.graphite

Partial log (click to expand)
```
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 26.38s
cleaning up
killing one (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/98ai277yc66vbw89ks6akskcjavn5a0h-vm-test-run-graphite
```
