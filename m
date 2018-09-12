From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.10.4 -> 0.11.1
Date: Wed, 12 Sep 2018 20:59:47 +0000
Message-ID: <46580.c420795816@nixpkgs.nixlore.dev>
In-Reply-To: <46580@nixpkgs.nixlore.dev>
References: <46580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46580#issuecomment-420795816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46580&attempt_id=ef7a8e2f-72b6-44f3-b3b5-1fdaec255d9e)

Attempted: tests.vault

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 9.55s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/53w96ql7bcqwzypx332yxxz3c0lz70y5-vm-test-run-vault
```
