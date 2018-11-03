From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 11.4.3 -> 11.4.4
Date: Sat, 03 Nov 2018 01:47:32 +0000
Message-ID: <49663.c435551493@nixpkgs.nixlore.dev>
In-Reply-To: <49663@nixpkgs.nixlore.dev>
References: <49663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49663#issuecomment-435551493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49663&attempt_id=7f2d675c-27d6-4c89-955c-125d92555c33)

Attempted: tests.gitlab

Partial log (click to expand)
```
gitlab: exit status 1
syncing
gitlab: running command: sync
gitlab: exit status 0
test script finished in 2470.25s
cleaning up
killing gitlab (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/1c50qr93dg7s2816xpykslcy6hijcf99-vm-test-run-gitlab
```
