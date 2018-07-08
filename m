From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: use upstream unit
Date: Sun, 08 Jul 2018 15:24:20 +0000
Message-ID: <43222.c403295237@nixpkgs.nixlore.dev>
In-Reply-To: <43222@nixpkgs.nixlore.dev>
References: <43222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43222#issuecomment-403295237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43222&attempt_id=83ae133e-c39f-466f-87c9-88a020f95264)

Attempted: tests.udisks2

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 24.60s
cleaning up
killing machine (pid 628)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/rcb6zwsij46sn9vlnji405kyl4mqxdzw-vm-test-run-udisks2
```
