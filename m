From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpfpm: allow configuring PHP package per-pool
Date: Sun, 18 Nov 2018 16:38:45 +0000
Message-ID: <41440.c439706342@nixpkgs.nixlore.dev>
In-Reply-To: <41440@nixpkgs.nixlore.dev>
References: <41440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41440#issuecomment-439706342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41440&attempt_id=04eec203-85da-4a52-9290-c787523d31ac)

Attempted: nixosTests.nextcloud

Partial log (click to expand)
```
nextcloud: exit status 0
test script finished in 192.87s
cleaning up
killing client (pid 631)
killing nextcloud (pid 644)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/z0gzsisgd983qm4z6s58wgfypi5n8jdp-vm-test-run-nextcloud-basic
/nix/store/51myk7pgmvwdkga4dbbls3gq2rnyj09d-vm-test-run-nextcloud-with-mysql-and-memcached
/nix/store/jn3rjgrz1l2a4q7vvwkzdf6b5bkqd4gi-vm-test-run-nextcloud-with-postgresql-and-redis
```
