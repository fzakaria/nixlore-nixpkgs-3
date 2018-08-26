From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/networking: fix routes and virtual tests
Date: Sun, 26 Aug 2018 12:39:31 +0000
Message-ID: <45649.c416036176@nixpkgs.nixlore.dev>
In-Reply-To: <45649@nixpkgs.nixlore.dev>
References: <45649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45649#issuecomment-416036176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45649&attempt_id=6812ba65-815d-4f58-a373-4b6cb2670a7b)

Attempted: tests.networking.scripted.virtual

Partial log (click to expand)
```
syncing
machine: running command: sync
machine# [   17.129383] systemd[1]: Stopped Link configuration of tap0.
machine: exit status 0
test script finished in 19.29s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3qjgmqn1hyhk4y1y7vzpzhain9a5spms-vm-test-run-Virtual-Networking-Scripted
```
