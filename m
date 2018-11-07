From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: 4.15 -> 4.16
Date: Wed, 07 Nov 2018 08:05:51 +0000
Message-ID: <49757.c436537988@nixpkgs.nixlore.dev>
In-Reply-To: <49757@nixpkgs.nixlore.dev>
References: <49757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49757#issuecomment-436537988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49757&attempt_id=eba70b19-928e-4fea-a4d3-9fb64b5bcd2b)

Attempted: tests.i3wm

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 35.19s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/yjyx88sd4ssq7gvrw7zlwy5mgprhy799-vm-test-run-i3wm
```
