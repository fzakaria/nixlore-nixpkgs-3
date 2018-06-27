From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.4 -> 5.2.0, replace hard coded version
Date: Wed, 27 Jun 2018 15:12:05 +0000
Message-ID: <42653.c400709981@nixpkgs.nixlore.dev>
In-Reply-To: <42653@nixpkgs.nixlore.dev>
References: <42653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42653#issuecomment-400709981
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42653&attempt_id=c54b8995-e45e-452b-9971-abd160b5d70f)

Attempted: tests.grafana

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 24.12s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/7ah97qyw50al6c969vk176n87gm8qd4s-vm-test-run-grafana
```
