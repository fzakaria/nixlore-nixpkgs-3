From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Add support for included files
Date: Sat, 03 Nov 2018 18:31:00 +0000
Message-ID: <49620.c435610579@nixpkgs.nixlore.dev>
In-Reply-To: <49620@nixpkgs.nixlore.dev>
References: <49620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49620#issuecomment-435610579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49620&attempt_id=9bf6454f-372c-4e08-8ce6-09f0b138a3de)

Attempted: tests.rspamd.simple

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 50.56s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/68wsymi49prvnnsfwr7q6x1kflbqr7za-vm-test-run-rspamd-simple
```
