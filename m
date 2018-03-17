From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.2.5 -> 3.3.0
Date: Sat, 17 Mar 2018 11:59:19 +0000
Message-ID: <36674.c373914797@nixpkgs.nixlore.dev>
In-Reply-To: <36674@nixpkgs.nixlore.dev>
References: <36674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36674#issuecomment-373914797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36674&attempt_id=0957050e-f90b-480e-88fe-10c4c8cc70e1)

Attempted: tests.dovecot

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 26.07s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/cxw4hqwf32a1aaj7pny4gbcsn9c1gnga-vm-test-run-dovecot
```
