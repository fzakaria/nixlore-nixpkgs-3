From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Mon, 27 Aug 2018 00:03:17 +0000
Message-ID: <39329.c416082896@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416082896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39329&attempt_id=ceff06ad-9d51-4dd9-89cf-d8724b235dcd)

Attempted: tests.initrd-network-ssh.unpredictable

Partial log (click to expand)
```
client# [   25.200972] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
test script finished in 26.74s
cleaning up
killing server (pid 622)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/ajacg9dk1lshv96b4yjc2ffa98w96q38-vm-test-run-initrd-network-ssh
```
