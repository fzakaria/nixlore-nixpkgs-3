From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/matrix-synapse: fix test
Date: Fri, 24 Aug 2018 18:57:12 +0000
Message-ID: <45596.c415851529@nixpkgs.nixlore.dev>
In-Reply-To: <45596@nixpkgs.nixlore.dev>
References: <45596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45596#issuecomment-415851529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45596&attempt_id=54a1978f-a761-42c7-a065-b501f0c61e37)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serversqlite# [  267.727708] synapse[788]: synapse.storage.background_updates: [] Adding index access_tokens_device_id to access_tokens
serversqlite# [  267.749789] synapse[788]: synapse.storage.background_updates: [] Updating u'access_tokens_device_index'. Updated 1 items in 34ms. (total_rate=None/ms, current_rate=None/ms, total_updated=0, batch_size=100)
serversqlite: exit status 0
test script finished in 272.74s
cleaning up
killing serverpostgres (pid 631)
killing serversqlite (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/mlkzsx2svhcfzi57a8i5ljb6m4m0z1as-vm-test-run-matrix-synapse
```
