From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport 18.09] nextcloud module: init
Date: Sun, 21 Oct 2018 13:16:41 +0000
Message-ID: <47859.c431667996@nixpkgs.nixlore.dev>
In-Reply-To: <47859@nixpkgs.nixlore.dev>
References: <47859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47859#issuecomment-431667996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47859&attempt_id=d07cf2d4-d397-4b7b-b215-ff0b578bfba8)

Attempted: tests.nextcloud.basic, tests.nextcloud.with-mysql-and-memcached, tests.nextcloud.with-postgresql-and-redis

Partial log (click to expand)
```
nextcloud: exit status 0
test script finished in 246.00s
cleaning up
killing client (pid 597)
killing nextcloud (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/x0by2kpks4yb7qgmsxh40sm30nkrgdfs-vm-test-run-nextcloud-basic
/nix/store/lldw27bsdj7hjsr1xs7fa9andh363wh3-vm-test-run-nextcloud-with-mysql-and-memcached
/nix/store/ywkf1cnrp06b7hq2fqdwgavh6579amzj-vm-test-run-nextcloud-with-postgresql-and-redis
```
