From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport 18.09] nextcloud module: init
Date: Thu, 04 Oct 2018 17:45:30 +0000
Message-ID: <47859.c427108884@nixpkgs.nixlore.dev>
In-Reply-To: <47859@nixpkgs.nixlore.dev>
References: <47859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47859#issuecomment-427108884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47859&attempt_id=a36c2ae1-5c22-43f0-a650-efa4f7c1d64c)

Attempted: tests.nextcloud.basic, tests.nextcloud.with-mysql-and-memcached, tests.nextcloud.with-postgresql-and-redis

Partial log (click to expand)
```
nextcloud: exit status 0
test script finished in 17.68s
cleaning up
killing client (pid 600)
killing nextcloud (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/i5vcw9fw54fzqkvy0j033838vfh6h8g3-vm-test-run-nextcloud-basic
/nix/store/75nb9wvkv1dqv9v87z23131m9rfk8rcq-vm-test-run-nextcloud-with-mysql-and-memcached
/nix/store/2vc4wfj1p6dik8cp5zq08ihxamln89p6-vm-test-run-nextcloud-with-postgresql-and-redis
```
