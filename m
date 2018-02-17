From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: 4.0.5 -> 4.1.1
Date: Sat, 17 Feb 2018 16:54:47 +0000
Message-ID: <35078.c366454557@nixpkgs.nixlore.dev>
In-Reply-To: <35078@nixpkgs.nixlore.dev>
References: <35078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35078#issuecomment-366454557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35078&attempt_id=bb396c53-8513-4496-8c01-d8557a64486f)

Partial log (click to expand)
```
server: exit status 1
syncing
server: running command: sync
server: exit status 0
test script finished in 6.60s
cleaning up
killing server (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/igxfry9f5j0h4rrngdfi3x1psfrivz2b-vm-test-run-powerdns
```
