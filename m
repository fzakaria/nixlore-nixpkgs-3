From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.tests.keymap: use new name of the colemak/en-latin9 keymap
Date: Thu, 22 Nov 2018 00:08:34 +0000
Message-ID: <50823.c440857736@nixpkgs.nixlore.dev>
In-Reply-To: <50823@nixpkgs.nixlore.dev>
References: <50823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50823#issuecomment-440857736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50823&attempt_id=68c0ab10-8d3a-428d-84b3-31b58fa21cf0)

Attempted: nixosTests.keymap.colemak

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 23.44s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/p2nicv40m3fzh443iamn0p9mqg6amz19-vm-test-run-keymap-colemak
```
