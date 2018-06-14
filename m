From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.31.1 -> 0.31.2
Date: Thu, 14 Jun 2018 17:21:35 +0000
Message-ID: <42028.c397373239@nixpkgs.nixlore.dev>
In-Reply-To: <42028@nixpkgs.nixlore.dev>
References: <42028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42028#issuecomment-397373239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42028&attempt_id=2b5ce54e-6709-40f0-9da0-75b9bd1541b3)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
server_sqlite: running command: sync
server_postgres# [   38.692909] synapse[1045]: synapse.storage.background_updates: [] Updating u'user_ips_device_index'. Updated 1 items in 16ms. (total_rate=None/ms, current_rate=None/ms, total_updated=0, batch_size=100)
server_sqlite: exit status 0
test script finished in 40.40s
cleaning up
killing server_postgres (pid 593)
killing server_sqlite (pid 605)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/7r0iz128w6prfr9l8zn0pkkhdx3j2s23-vm-test-run-matrix-synapse
```
