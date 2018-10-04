From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport 18.09] nextcloud module: init
Date: Thu, 04 Oct 2018 17:51:54 +0000
Message-ID: <47859.c427110963@nixpkgs.nixlore.dev>
In-Reply-To: <47859@nixpkgs.nixlore.dev>
References: <47859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47859#issuecomment-427110963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47859&attempt_id=26202e45-e87b-4f5c-9187-20548869ce1c)

Attempted: tests.nextcloud.basic, tests.nextcloud.with-mysql-and-memcached, tests.nextcloud.with-postgresql-and-redis

Partial log (click to expand)
```
nextcloud: exit status 0
test script finished in 201.12s
cleaning up
killing client (pid 631)
killing nextcloud (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/6q12byimpylcak97r27hf5090swwsnnj-vm-test-run-nextcloud-basic
/nix/store/0bjap8yacsmhhf9j9m79yiks3g6y51i3-vm-test-run-nextcloud-with-mysql-and-memcached
/nix/store/xxzicfxywha9fyzgyg64xv9mxhmd9plj-vm-test-run-nextcloud-with-postgresql-and-redis
```
