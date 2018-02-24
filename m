From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: Unbreak initial database creation
Date: Sat, 24 Feb 2018 19:06:56 +0000
Message-ID: <35241.c368251614@nixpkgs.nixlore.dev>
In-Reply-To: <35241@nixpkgs.nixlore.dev>
References: <35241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35241#issuecomment-368251614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35241&attempt_id=99b50a34-afe4-4334-8b34-3dc0508ead6d)

Partial log (click to expand)
```
syncing
master: running command: sync
master: exit status 0
test script finished in 41.33s
cleaning up
killing master (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-mysql.drv-0/vde1.ctl': Directory not empty
/nix/store/5xjjbnavs60m0q59a1samr8lf9spajni-vm-test-run-mysql
/nix/store/5g75y9jcmlx97d025683hygs1f4y06kr-vm-test-run-mysql-backup
```
