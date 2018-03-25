From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgmanage 10.1.1
Date: Sun, 25 Mar 2018 13:56:26 +0000
Message-ID: <36452.c375972424@nixpkgs.nixlore.dev>
In-Reply-To: <36452@nixpkgs.nixlore.dev>
References: <36452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36452#issuecomment-375972424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36452&attempt_id=39da0097-b109-4360-8f53-ca39ad33e74a)

Attempted: tests.pgmanage

Partial log (click to expand)
```
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 36.80s
cleaning up
killing one (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3xwk636j3p8w5ii8l1vh976bgg0wbnrj-vm-test-run-pgmanage
```
