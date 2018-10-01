From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nix-ssh-serve.nix: Use stable nix
Date: Mon, 01 Oct 2018 08:16:25 +0000
Message-ID: <47584.c425824652@nixpkgs.nixlore.dev>
In-Reply-To: <47584@nixpkgs.nixlore.dev>
References: <47584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47584#issuecomment-425824652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47584&attempt_id=29c361d8-f121-4e64-9de7-42b719355292)

Attempted: tests.nix-ssh-serve

Partial log (click to expand)
```
server# [   27.140823] systemd[1]: user-runtime-dir@104.service: Unit not needed anymore. Stopping.
server# [   27.160597] systemd[1]: Stopped User Manager for UID 104.
client: exit status 0
test script finished in 29.37s
cleaning up
killing server (pid 597)
killing client (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/z1id9d94rjxdrx4h1ww6i20pv82whmns-vm-test-run-nix-ssh-serve
```
