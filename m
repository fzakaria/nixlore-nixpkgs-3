From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xautolock: implement basic test to confirm functionality
Date: Tue, 13 Mar 2018 20:38:54 +0000
Message-ID: <36706.c372810385@nixpkgs.nixlore.dev>
In-Reply-To: <36706@nixpkgs.nixlore.dev>
References: <36706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36706#issuecomment-372810385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36706&attempt_id=c56585d0-6043-4d6b-aed4-a64d1e75fc75)

Attempted: tests.xautolock

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 142.89s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/jdpcb4rlh8lhlif2rp250y53nw0ns9j4-vm-test-run-xautolock
```
