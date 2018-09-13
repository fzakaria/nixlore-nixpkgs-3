From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.3 -> 5.2.4
Date: Thu, 13 Sep 2018 17:51:42 +0000
Message-ID: <46617.c421094745@nixpkgs.nixlore.dev>
In-Reply-To: <46617@nixpkgs.nixlore.dev>
References: <46617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46617#issuecomment-421094745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46617&attempt_id=01237689-3687-4a2a-a182-57155601e56b)

Attempted: tests.grafana

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 11.38s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/vszyrrpg5fdhddyf1vbp2pfh4dkpkydb-vm-test-run-grafana
```
