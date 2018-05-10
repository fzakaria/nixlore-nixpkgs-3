From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/graphite: fix test
Date: Thu, 10 May 2018 21:43:55 +0000
Message-ID: <40304.c388195520@nixpkgs.nixlore.dev>
In-Reply-To: <40304@nixpkgs.nixlore.dev>
References: <40304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40304#issuecomment-388195520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40304&attempt_id=9913bb29-dbc5-43b5-972b-c2669a6e0229)

Attempted: tests.graphite

Partial log (click to expand)
```
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 43.34s
cleaning up
killing one (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/kpylskp15wa4hng0fx8slqkar8znrhj3-vm-test-run-graphite
```
