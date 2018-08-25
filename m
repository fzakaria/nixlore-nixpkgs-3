From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/munin: fix non-deterministic failure
Date: Sat, 25 Aug 2018 12:58:17 +0000
Message-ID: <45622.c415967585@nixpkgs.nixlore.dev>
In-Reply-To: <45622@nixpkgs.nixlore.dev>
References: <45622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45622#issuecomment-415967585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45622&attempt_id=c43f94b0-ba58-41d6-bf19-242b237634e8)

Attempted: tests.munin

Partial log (click to expand)
```
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 32.81s
cleaning up
killing one (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/l009a408j4pp7d86fr6xz8anxk4m2x58-vm-test-run-munin
```
