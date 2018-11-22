From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.tests.keymap: use new name of the colemak/en-latin9 keymap
Date: Thu, 22 Nov 2018 00:03:05 +0000
Message-ID: <50823.c440856206@nixpkgs.nixlore.dev>
In-Reply-To: <50823@nixpkgs.nixlore.dev>
References: <50823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50823#issuecomment-440856206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50823&attempt_id=7a5a7c35-5448-40a9-8fb1-b23a67edea3d)

Attempted: nixosTests.keymap.colemak

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 19.23s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/v58zks4y4fb7d9xlcc0n04rvjxvf8hdx-vm-test-run-keymap-colemak
```
