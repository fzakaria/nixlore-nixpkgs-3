From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/novacomd: prevent non-deterministic failure
Date: Tue, 04 Sep 2018 21:05:07 +0000
Message-ID: <46063.c418517563@nixpkgs.nixlore.dev>
In-Reply-To: <46063@nixpkgs.nixlore.dev>
References: <46063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46063#issuecomment-418517563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46063&attempt_id=ae608172-d7b6-486d-b4ee-456392fc51c0)

Attempted: tests.novacomd

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 8.26s
cleaning up
killing machine (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/02a62jd089m7kj8nywfazhx84i8qs210-vm-test-run-novacomd
```
