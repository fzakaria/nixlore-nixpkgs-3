From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.28.1 -> 0.30.0
Date: Thu, 24 May 2018 17:32:00 +0000
Message-ID: <41036.c391797176@nixpkgs.nixlore.dev>
In-Reply-To: <41036@nixpkgs.nixlore.dev>
References: <41036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41036#issuecomment-391797176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41036&attempt_id=80be2cf6-1142-4bf7-98fd-34f52c035272)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
server_sqlite: exit status 0
server_postgres: running command: sync
server_postgres: exit status 0
test script finished in 100.14s
cleaning up
killing server_sqlite (pid 627)
killing server_postgres (pid 640)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/vdnv3hzfys80kc3khka323vccnjyfahm-vm-test-run-matrix-synapse
```
