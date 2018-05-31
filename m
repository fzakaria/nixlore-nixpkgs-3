From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/iftop: fix non-deterministic failure
Date: Thu, 31 May 2018 11:58:10 +0000
Message-ID: <41309.c393507103@nixpkgs.nixlore.dev>
In-Reply-To: <41309@nixpkgs.nixlore.dev>
References: <41309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41309#issuecomment-393507103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41309&attempt_id=e61222d0-5a01-4cd3-b144-f505d19a05f3)

Attempted: tests.iftop

Partial log (click to expand)
```
withoutIftop: running command: sync
withoutIftop: exit status 0
2 out of 2 tests succeeded
test script finished in 99.04s
cleaning up
killing withIftop (pid 627)
killing withoutIftop (pid 650)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/xdrbw2x0yxp340xpfcw32cqmil2k0snm-vm-test-run-iftop
```
