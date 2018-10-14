From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 14.0.1 -> 14.0.3
Date: Sun, 14 Oct 2018 10:37:21 +0000
Message-ID: <48319.c429615495@nixpkgs.nixlore.dev>
In-Reply-To: <48319@nixpkgs.nixlore.dev>
References: <48319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48319#issuecomment-429615495
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48319&attempt_id=76e82d4c-347c-4f93-bb0d-0539ed055b33)

Attempted: tests.nextcloud.basic

Partial log (click to expand)
```
client: exit status 0
nextcloud: running command: sync
nextcloud: exit status 0
test script finished in 73.57s
cleaning up
killing client (pid 631)
killing nextcloud (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/8llkdhyzqbj8d6m9ffhydnis7fvh0njw-vm-test-run-nextcloud-basic
```
