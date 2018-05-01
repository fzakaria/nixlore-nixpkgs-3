From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP fwupd: 1.0.5 -> 1.1.0
Date: Tue, 01 May 2018 11:53:46 +0000
Message-ID: <39792.c385654728@nixpkgs.nixlore.dev>
In-Reply-To: <39792@nixpkgs.nixlore.dev>
References: <39792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39792#issuecomment-385654728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39792&attempt_id=74b2fc5e-40cd-4093-b133-cd295b2eaad1)

Attempted: tests.fwupd

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 22.88s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zcwgkamrvyjw071qxafl11sz8jgpsbvf-vm-test-run-fwupd
```
