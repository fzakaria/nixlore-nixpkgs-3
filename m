From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.2.5 -> 3.3.0
Date: Sat, 17 Mar 2018 11:04:41 +0000
Message-ID: <36674.c373911828@nixpkgs.nixlore.dev>
In-Reply-To: <36674@nixpkgs.nixlore.dev>
References: <36674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36674#issuecomment-373911828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36674&attempt_id=c6f5d77a-f01d-4e76-b4a3-838ca6c955c9)

Attempted: tests.dovecot

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 30.95s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/gqi4p02iqmrlrppmdsyrdc3b9y7x9vm9-vm-test-run-dovecot
```
