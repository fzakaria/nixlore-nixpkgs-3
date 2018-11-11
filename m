From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incron: added nixos test to ensure expected behaviour
Date: Sun, 11 Nov 2018 02:35:41 +0000
Message-ID: <50210.c437638610@nixpkgs.nixlore.dev>
In-Reply-To: <50210@nixpkgs.nixlore.dev>
References: <50210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50210#issuecomment-437638610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50210&attempt_id=8c5a1ccc-c996-4a54-86bd-cd0242eff44a)

Attempted: tests.incron

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 24.72s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/mq3fh5rhrw29vg5bxfqvlc19jv2jvcj3-vm-test-run-incron
```
