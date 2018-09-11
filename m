From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Tue, 11 Sep 2018 15:18:37 +0000
Message-ID: <38698.c420311710@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-420311710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38698&attempt_id=5d7dea72-e361-4359-a5e2-3340cca49f0a)

Attempted: tests.postgresql.postgresql10, tests.postgresql.postgresql11, tests.postgresql.postgresql93, tests.postgresql.postgresql94, tests.postgresql.postgresql95, tests.postgresql.postgresql96

Partial log (click to expand)
```
syncing
test script finished in 65.41s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/mk98qvgs2w57i2fxc2g1c3amydp9ky9g-vm-test-run-postgresql10
/nix/store/j80bwkkqibwhrvy6rprlvpm1114f12xf-vm-test-run-postgresql11
/nix/store/l7fr93vxk247903k5iq04pq21s1zvn2x-vm-test-run-postgresql93
/nix/store/mh9p9njljlkr31saqxip7crpz3y0dn9w-vm-test-run-postgresql94
/nix/store/dp3n1hhydxxnazjwxph4qws0zyv8k59n-vm-test-run-postgresql95
/nix/store/zhi50awz9lhiq057kpvrfh6k08yniy71-vm-test-run-postgresql96
```
