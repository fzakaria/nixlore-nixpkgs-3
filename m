From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix evaluation of two tests
Date: Fri, 10 Aug 2018 14:20:53 +0000
Message-ID: <44870.c412097016@nixpkgs.nixlore.dev>
In-Reply-To: <44870@nixpkgs.nixlore.dev>
References: <44870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44870#issuecomment-412097016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44870&attempt_id=fc92cf4d-fcd1-48fe-85cc-4d0f666f8d37)

Attempted: tests.yabar

Partial log (click to expand)
```
yabar: exit status 1
syncing
yabar: running command: sync
yabar: exit status 0
test script finished in 35.02s
cleaning up
killing yabar (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/q09bh05k5wl2bl3cz614zvh1aipg690h-vm-test-run-yabar
```
