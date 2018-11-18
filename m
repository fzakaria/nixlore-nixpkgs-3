From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpfpm: allow configuring PHP package per-pool
Date: Sun, 18 Nov 2018 16:40:15 +0000
Message-ID: <41440.c439706471@nixpkgs.nixlore.dev>
In-Reply-To: <41440@nixpkgs.nixlore.dev>
References: <41440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41440#issuecomment-439706471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41440&attempt_id=584f0aca-3819-4783-b786-0c3138b467db)

Attempted: nixosTests.nextcloud

Partial log (click to expand)
```
nextcloud: exit status 0
test script finished in 47.46s
cleaning up
killing client (pid 597)
killing nextcloud (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/bhpqbb31w84z7f95c84y0wp6mwfwmxkw-vm-test-run-nextcloud-basic
/nix/store/5b6g38wlb72v3vf6xs53c06aib4khr5j-vm-test-run-nextcloud-with-mysql-and-memcached
/nix/store/sg53sjrbl53sk1ldsggyp0n0j8vk4hi3-vm-test-run-nextcloud-with-postgresql-and-redis
```
