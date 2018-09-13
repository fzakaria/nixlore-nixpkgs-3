From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.3 -> 5.2.4 (backport 18.09)
Date: Thu, 13 Sep 2018 17:57:27 +0000
Message-ID: <46618.c421096583@nixpkgs.nixlore.dev>
In-Reply-To: <46618@nixpkgs.nixlore.dev>
References: <46618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46618#issuecomment-421096583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46618&attempt_id=b783d85a-93e7-4445-bdc9-071e37b74a87)

Attempted: tests.grafana

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 16.91s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/mv3mq2lxnhh3w348xw08l8i4rq8s4z1y-vm-test-run-grafana
```
