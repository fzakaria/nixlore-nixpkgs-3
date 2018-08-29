From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/mesos: fix test
Date: Wed, 29 Aug 2018 16:57:53 +0000
Message-ID: <45758.c417027077@nixpkgs.nixlore.dev>
In-Reply-To: <45758@nixpkgs.nixlore.dev>
References: <45758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45758#issuecomment-417027077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45758&attempt_id=e24dcf47-9caa-475b-bc5c-6575718b4360)

Attempted: tests.mesos

Partial log (click to expand)
```
slave: exit status 0
master: running command: sync
master: exit status 0
test script finished in 18.91s
cleaning up
killing slave (pid 600)
killing master (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/y7c49cw4l1ss9b67lj91xvmilhq69bm6-vm-test-run-mesos
```
