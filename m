From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.6p1 -> 7.7p1
Date: Wed, 23 May 2018 14:51:25 +0000
Message-ID: <40967.c391376446@nixpkgs.nixlore.dev>
In-Reply-To: <40967@nixpkgs.nixlore.dev>
References: <40967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40967#issuecomment-391376446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40967&attempt_id=95d92002-24c3-4e5d-89bc-c3dad17c322c)

Attempted: tests.nix-ssh-serve, tests.openssh, tests.initrd-network-ssh

The following builds were skipped because they don't evaluate on x86_64-linux: tests.ssh-keys

Partial log (click to expand)
```
server: running command: sync
server# [    8.272453] systemd[1]: Stopping User Manager for UID 104...
server: exit status 0
test script finished in 9.25s
cleaning up
killing client (pid 596)
killing server (pid 608)
server# [    8.276445] systemd[767]: Stopped target Default.
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
```
