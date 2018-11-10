From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] powerdns: 4.1.4 -> 4.1.5 / pdns-recursor: 4.1.3 -> 4.1.7
Date: Sat, 10 Nov 2018 18:59:27 +0000
Message-ID: <50200.c437610953@nixpkgs.nixlore.dev>
In-Reply-To: <50200@nixpkgs.nixlore.dev>
References: <50200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50200#issuecomment-437610953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50200&attempt_id=540b11bf-4d7d-41c6-a754-dec88d66e367)

Attempted: tests.powerdns

Partial log (click to expand)
```
server: exit status 1
syncing
server: running command: sync
server: exit status 0
test script finished in 27.58s
cleaning up
killing server (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/nfqk9aglfxxgdx1l4dj3qfffjz95vdsr-vm-test-run-powerdns
```
