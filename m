From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: Explicitly set datadir in my.cnf
Date: Thu, 15 Nov 2018 01:53:28 +0000
Message-ID: <49838.c438886866@nixpkgs.nixlore.dev>
In-Reply-To: <49838@nixpkgs.nixlore.dev>
References: <49838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49838#issuecomment-438886866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49838&attempt_id=64d61b40-3d8c-45b2-be6e-b2bfd32ac395)

Attempted: nixosTests.mysql

Partial log (click to expand)
```
master: exit status 1
syncing
master: running command: sync
master: exit status 0
test script finished in 173.14s
cleaning up
killing master (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/93m3mi74hfmgq6qazmygjd9y75wbmddi-vm-test-run-mysql
```
