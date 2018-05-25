From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: matrix-synapse: 0.28.1 -> 0.30.0
Date: Fri, 25 May 2018 11:46:03 +0000
Message-ID: <41075.c392028377@nixpkgs.nixlore.dev>
In-Reply-To: <41075@nixpkgs.nixlore.dev>
References: <41075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41075#issuecomment-392028377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41075&attempt_id=ea360e72-2cb1-4e85-896b-640e3cf86a28)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
server_postgres# [   34.037650] synapse[980]: synapse.storage.background_updates: [] Starting update batch on background update 'user_ips_device_index'
server_postgres# [   34.041104] synapse[980]: synapse.storage.background_updates: [] Adding index user_ips_device_id to user_ips
server_postgres: exit status 0
test script finished in 38.38s
cleaning up
killing server_sqlite (pid 593)
killing server_postgres (pid 604)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/smhrkc5fihwn12dzrlqcjdpaidb007lh-vm-test-run-matrix-synapse
```
