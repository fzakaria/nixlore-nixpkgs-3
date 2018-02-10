From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] boot.kernel.features: add nixos option for setting kernel features
Date: Sat, 10 Feb 2018 17:23:49 +0000
Message-ID: <34791.c364673637@nixpkgs.nixlore.dev>
In-Reply-To: <34791@nixpkgs.nixlore.dev>
References: <34791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34791#issuecomment-364673637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34791&attempt_id=d7701782-a73f-422d-952b-477564b1db0b)

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 14.61s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/31wwxqiwbzq12jjq2dmp3ava1ak75k7v-vm-test-run-kernel-latest
```
