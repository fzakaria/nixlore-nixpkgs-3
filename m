From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/atd: wait for atd to start
Date: Fri, 21 Sep 2018 07:31:57 +0000
Message-ID: <47102.c423441660@nixpkgs.nixlore.dev>
In-Reply-To: <47102@nixpkgs.nixlore.dev>
References: <47102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47102#issuecomment-423441660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47102&attempt_id=9e392ceb-1f6d-46b4-a1cd-86efab44804f)

Attempted: tests.atd

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 108.13s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/g17v5ylnmgamn70pwaxmajfhyr04w17b-vm-test-run-atd
```
