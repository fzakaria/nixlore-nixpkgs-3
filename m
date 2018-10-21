From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport 18.09] nextcloud module: init
Date: Sun, 21 Oct 2018 13:14:35 +0000
Message-ID: <47859.c431667835@nixpkgs.nixlore.dev>
In-Reply-To: <47859@nixpkgs.nixlore.dev>
References: <47859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47859#issuecomment-431667835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47859&attempt_id=e626b621-c876-4e8f-86a1-cfdda7fb2c01)

Attempted: tests.nextcloud.basic, tests.nextcloud.with-mysql-and-memcached, tests.nextcloud.with-postgresql-and-redis

Partial log (click to expand)
```
client: exit status 0
test script finished in 280.44s
cleaning up
killing nextcloud (pid 631)
killing client (pid 644)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/ccwwi3l27vq6q21wdffjc4fifc12ip07-vm-test-run-nextcloud-basic
/nix/store/sbhag7cybdhni25w5z2qb3zfgyyxpbra-vm-test-run-nextcloud-with-mysql-and-memcached
/nix/store/9k92c96xkcm7d264gz5f6z8949glcjjs-vm-test-run-nextcloud-with-postgresql-and-redis
```
