From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/osquery: add test
Date: Mon, 30 Apr 2018 14:54:34 +0000
Message-ID: <39709.c385423399@nixpkgs.nixlore.dev>
In-Reply-To: <39709@nixpkgs.nixlore.dev>
References: <39709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39709#issuecomment-385423399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39709&attempt_id=b5f22c2d-3e2b-452d-bbbe-3025e7e44b5b)

Attempted: tests.osquery

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 32.62s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/419fvbvqac8khi1ycpxx491isyjvvzzf-vm-test-run-osquery
```
