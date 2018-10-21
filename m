From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: 4.7.9 -> 4.7.10
Date: Sun, 21 Oct 2018 21:34:04 +0000
Message-ID: <48787.c431706008@nixpkgs.nixlore.dev>
In-Reply-To: <48787@nixpkgs.nixlore.dev>
References: <48787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48787#issuecomment-431706008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48787&attempt_id=3cf9b01b-4419-498b-ac63-6906be70521a)

Attempted: tests.samba

Partial log (click to expand)
```
server: exit status 0
client: running command: sync
client: exit status 0
test script finished in 77.57s
cleaning up
killing server (pid 631)
killing client (pid 651)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/f8l0yij8paym7ddp40nmxz15mm5bfg6n-vm-test-run-samba
```
