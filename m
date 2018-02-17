From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.15.post1 -> 1.0.0
Date: Sat, 17 Feb 2018 10:11:46 +0000
Message-ID: <35061.c366431147@nixpkgs.nixlore.dev>
In-Reply-To: <35061@nixpkgs.nixlore.dev>
References: <35061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35061#issuecomment-366431147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35061&attempt_id=4eb14ddc-de2a-4060-aea4-7287d0e1e953)

Partial log (click to expand)
```
drwxr-xr-x 4 bbworker bbworker 4096 Feb 17 10:11 .
drwx------ 3 bbworker bbworker 4096 Feb 17 10:11 ..
-rw------- 1 bbworker bbworker 1236 Feb 17 10:11 buildbot.tac
drwxr-xr-x 2 bbworker bbworker 4096 Feb 17 10:11 info
drwxr-xr-x 2 bbworker bbworker 4096 Feb 17 10:11 runtests
-rw-r--r-- 1 bbworker bbworker    9 Feb 17 10:11 twistd.hostname
-rw-r--r-- 1 bbworker bbworker 1554 Feb 17 10:11 twistd.log
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/jwxb0857p373654rdw7ldkrgdkdz4hl5-vm-test-run-buildbot
```
