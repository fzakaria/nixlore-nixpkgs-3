From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable Kerberos by default for OpenSSH
Date: Sun, 28 Jan 2018 21:15:13 +0000
Message-ID: <34348.r92065944@nixpkgs.nixlore.dev>
In-Reply-To: <34348@nixpkgs.nixlore.dev>
References: <34348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34348#pullrequestreview-92065944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34348)

Partial log (click to expand)
```
client# [    9.711402] reboot: Power down
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
test script finished in 11.03s
cleaning up
killing server (pid 604)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-initrd-network-ssh.drv-0/vde1.ctl': Directory not empty
/nix/store/xjmnn5yrxcsgmwgvxdml9hdidhvqrdcy-vm-test-run-initrd-network-ssh
```
