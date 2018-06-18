From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 3.2.2 -> 3.2.8
Date: Mon, 18 Jun 2018 15:22:30 +0000
Message-ID: <42164.c398092369@nixpkgs.nixlore.dev>
In-Reply-To: <42164@nixpkgs.nixlore.dev>
References: <42164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42164#issuecomment-398092369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42164&attempt_id=504abfb8-4d78-43db-a602-b179614345b2)

Attempted: tests.osquery

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 14.66s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/acaz9xww4asxnnm25csk2wa0qplfrmwq-vm-test-run-osquery
```
