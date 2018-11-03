From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] gitlab fixes
Date: Sat, 03 Nov 2018 12:17:00 +0000
Message-ID: <49682.c435583379@nixpkgs.nixlore.dev>
In-Reply-To: <49682@nixpkgs.nixlore.dev>
References: <49682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49682#issuecomment-435583379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49682&attempt_id=e72dbb54-e7ee-4a4f-b7e5-f98150f9fdf7)

Attempted: tests.gitlab

Partial log (click to expand)
```
gitlab: exit status 1
syncing
gitlab: running command: sync
gitlab: exit status 0
test script finished in 1596.85s
cleaning up
killing gitlab (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/2cv8hf6836xyiggwzj7hhj39393r6635-vm-test-run-gitlab
```
