From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.0.4 -> 5.1.0
Date: Thu, 26 Apr 2018 19:53:53 +0000
Message-ID: <39565.c384769061@nixpkgs.nixlore.dev>
In-Reply-To: <39565@nixpkgs.nixlore.dev>
References: <39565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39565#issuecomment-384769061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39565&attempt_id=c1bce054-723d-4afd-bdba-fa3e89939141)

Attempted: tests.grafana

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 81.64s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/9ak2m6hs80y1bch05qys3cvslb2pgkcc-vm-test-run-grafana
```
