From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incron: added nixos test to ensure expected behaviour
Date: Sun, 11 Nov 2018 01:59:13 +0000
Message-ID: <50210.c437637055@nixpkgs.nixlore.dev>
In-Reply-To: <50210@nixpkgs.nixlore.dev>
References: <50210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50210#issuecomment-437637055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50210&attempt_id=20220ba8-d9d4-40cf-85e6-4e6d2fcfffd0)

Attempted: tests.incron

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 24.52s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/37a72x3r1gfdmax58180i1nzp7binqyf-vm-test-run-incron
```
