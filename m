From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Add support for included files
Date: Sat, 03 Nov 2018 18:31:33 +0000
Message-ID: <49620.c435610612@nixpkgs.nixlore.dev>
In-Reply-To: <49620@nixpkgs.nixlore.dev>
References: <49620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49620#issuecomment-435610612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49620&attempt_id=8466fb34-ebd2-491a-9ce3-3580c6f15d6a)

Attempted: tests.rspamd.simple

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 60.11s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/ynsa8h0i1v3rxxxhdp3zlyagi0r4l08c-vm-test-run-rspamd-simple
```
