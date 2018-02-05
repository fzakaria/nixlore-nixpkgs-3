From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Mon, 05 Feb 2018 01:46:09 +0000
Message-ID: <31223.c362960419@nixpkgs.nixlore.dev>
In-Reply-To: <31223@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#issuecomment-362960419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.31223&attempt_id=c2de602f-9319-4d46-9d49-e847d4ec59fb)

Partial log (click to expand)
```
server_sqlite: exit status 0
server_postgres: running command: sync
server_postgres: exit status 0
test script finished in 96.08s
cleaning up
killing server_sqlite (pid 627)
killing server_postgres (pid 638)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zz4ih0kcjpw8hs6yjv8js8is1a2xwp2l-vm-test-run-matrix-synapse
```
