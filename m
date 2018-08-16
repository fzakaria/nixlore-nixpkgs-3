From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.6 -> 4.7.9
Date: Thu, 16 Aug 2018 08:09:48 +0000
Message-ID: <45091.c413462363@nixpkgs.nixlore.dev>
In-Reply-To: <45091@nixpkgs.nixlore.dev>
References: <45091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45091#issuecomment-413462363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45091&attempt_id=ce827300-18e1-4c82-9526-872b1e4f338e)

Attempted: tests.samba

Partial log (click to expand)
```
client: exit status 0
server: running command: sync
server: exit status 0
test script finished in 49.42s
cleaning up
killing client (pid 647)
killing server (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/czsbjdhgrxgkwxal728kgx3liblaplfk-vm-test-run-samba
```
