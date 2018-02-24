From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: Unbreak initial database creation
Date: Sat, 24 Feb 2018 18:41:26 +0000
Message-ID: <35241.c368249829@nixpkgs.nixlore.dev>
In-Reply-To: <35241@nixpkgs.nixlore.dev>
References: <35241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35241#issuecomment-368249829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35241&attempt_id=257cf916-3090-4ecd-9c68-9a1fc36c417d)

Partial log (click to expand)
```
test script finished in 51.80s
cleaning up
killing slave1 (pid 649)
killing master (pid 627)
killing slave2 (pid 661)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/42kiivk3la7g3871rvvxkblyajjkv29f-vm-test-run-mysql
/nix/store/021sgvxvxbna4pdd17yyd30f5pjvlvf4-vm-test-run-mysql-backup
/nix/store/hp9bhwp9gqfynagqlg45fwnb2a95l60g-vm-test-run-mysql-replication
```
