From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/matrix-synapse: fix test
Date: Fri, 24 Aug 2018 21:48:52 +0000
Message-ID: <45596.c415891539@nixpkgs.nixlore.dev>
In-Reply-To: <45596@nixpkgs.nixlore.dev>
References: <45596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45596#issuecomment-415891539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45596&attempt_id=14f2e68e-f071-4240-80d0-6873e6897e6b)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serverpostgres# [  292.325043] sudo[707]: pam_unix(sudo:session): session closed for user postgres
error: timed out waiting for the VM to connect
timed out waiting for the VM to connect
cleaning up
killing serversqlite (pid 600)
killing serverpostgres (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/zw22p3inaw2zal514h3b9mqnnj9zy5ws-vm-test-run-matrix-synapse.drv' failed with exit code 4
error: build of '/nix/store/zw22p3inaw2zal514h3b9mqnnj9zy5ws-vm-test-run-matrix-synapse.drv' failed
```
