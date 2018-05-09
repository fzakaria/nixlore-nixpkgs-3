From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.1 -> 5.1.2
Date: Wed, 09 May 2018 12:00:41 +0000
Message-ID: <40216.c387715869@nixpkgs.nixlore.dev>
In-Reply-To: <40216@nixpkgs.nixlore.dev>
References: <40216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40216#issuecomment-387715869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40216&attempt_id=8ee4a35d-dfdc-4d94-96e7-391d96998411)

Attempted: tests.grafana

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 58.19s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/05ivdka0xv1jxghb0858cf2hk0wwf0v3-vm-test-run-grafana
```
