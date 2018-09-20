From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yabar: fix module & test
Date: Thu, 20 Sep 2018 10:41:12 +0000
Message-ID: <46954.c423135263@nixpkgs.nixlore.dev>
In-Reply-To: <46954@nixpkgs.nixlore.dev>
References: <46954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46954#issuecomment-423135263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46954&attempt_id=04e8c6ff-950e-4ec0-9755-5ac2617a6398)

Attempted: tests.yabar

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 22.24s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/0pp0iraa7iz23kbmvxlj03wlrzi1bkzp-vm-test-run-yabar
```
