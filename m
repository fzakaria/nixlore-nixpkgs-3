From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/matrix-synapse: fix test
Date: Sun, 26 Aug 2018 08:38:13 +0000
Message-ID: <45596.c416023154@nixpkgs.nixlore.dev>
In-Reply-To: <45596@nixpkgs.nixlore.dev>
References: <45596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45596#issuecomment-416023154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45596&attempt_id=b286f73c-585a-48d1-bd11-5f76d1f9f0f0)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serverpostgres: running command: sync
serverpostgres# [  114.616315] synapse[1173]: synapse.storage.background_updates: [] Updating u'user_ips_device_index'. Updated 1 items in 18ms. (total_rate=None/ms, current_rate=None/ms, total_updated=0, batch_size=100)
serverpostgres: exit status 0
test script finished in 116.17s
cleaning up
killing serversqlite (pid 631)
killing serverpostgres (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/fcn8r5v67m132wbhy8957d4gkjbv8rd1-vm-test-run-matrix-synapse
```
