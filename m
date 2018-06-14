From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] matrix-synapse: 0.30.0 -> 0.31.2
Date: Thu, 14 Jun 2018 17:24:36 +0000
Message-ID: <42029.c397374096@nixpkgs.nixlore.dev>
In-Reply-To: <42029@nixpkgs.nixlore.dev>
References: <42029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42029#issuecomment-397374096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42029&attempt_id=9c922b79-2216-464f-90ed-636d6cb09f0d)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
server_postgres# [  100.939556] synapse[1088]: synapse.storage.background_updates: [] Adding index user_ips_device_id to user_ips
server_postgres# [  100.957248] synapse[1088]: synapse.storage.background_updates: [] Updating u'user_ips_device_index'. Updated 1 items in 13ms. (total_rate=None/ms, current_rate=None/ms, total_updated=0, batch_size=100)
server_postgres: exit status 0
test script finished in 102.33s
cleaning up
killing server_sqlite (pid 627)
killing server_postgres (pid 639)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/4nrdx577xrllrqg84030x179yr0xmsi3-vm-test-run-matrix-synapse
```
