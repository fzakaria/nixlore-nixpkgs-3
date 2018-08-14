From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 2017-11-21 -> 2018-08-07
Date: Tue, 14 Aug 2018 07:24:45 +0000
Message-ID: <44841.c412779441@nixpkgs.nixlore.dev>
In-Reply-To: <44841@nixpkgs.nixlore.dev>
References: <44841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44841#issuecomment-412779441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44841&attempt_id=0452bc72-f82e-402a-bff7-41cf2c7d64a4)

Attempted: tests.hydra

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 41.48s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/6a88pnvm89k4ka5yqz745i366kcivq2b-vm-test-run-hydra-init-localdb
```
