From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Mon, 05 Feb 2018 02:14:10 +0000
Message-ID: <31223.c362963496@nixpkgs.nixlore.dev>
In-Reply-To: <31223@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#issuecomment-362963496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.31223&attempt_id=none)

Partial log (click to expand)
```
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
building of ‘/nix/store/gv2w80vfbi4ji7c36f6az8c4mzhqmmry-vm-test-run-matrix-synapse.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/gv2w80vfbi4ji7c36f6az8c4mzhqmmry-vm-test-run-matrix-synapse.drv’ failed
```
