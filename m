From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add test
Date: Mon, 29 Jan 2018 14:18:53 +0000
Message-ID: <33315.r92215144@nixpkgs.nixlore.dev>
In-Reply-To: <33315@nixpkgs.nixlore.dev>
References: <33315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33315#pullrequestreview-92215144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33315)

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 15.57s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-borgbackup.drv-0/vde1.ctl': Directory not empty
/nix/store/2rkqy6w47i0rrlc5r8wdn1dgi6snjipk-vm-test-run-borgbackup
```
