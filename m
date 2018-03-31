From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos testing: significantly reduce deps needed for OCR tests
Date: Sat, 31 Mar 2018 07:03:33 +0000
Message-ID: <38181.c377671921@nixpkgs.nixlore.dev>
In-Reply-To: <38181@nixpkgs.nixlore.dev>
References: <38181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38181#issuecomment-377671921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38181&attempt_id=49063d3b-e55b-42f1-b65c-80502cf93d2c)

Attempted: tests.slim, tests.sddm

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 22.98s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/0q7vi2a932sqz3pp1zrh60fdlgz1h6lj-vm-test-run-slim
```
