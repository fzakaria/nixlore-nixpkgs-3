From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] gitlab fixes
Date: Sat, 03 Nov 2018 12:30:22 +0000
Message-ID: <49682.c435584217@nixpkgs.nixlore.dev>
In-Reply-To: <49682@nixpkgs.nixlore.dev>
References: <49682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49682#issuecomment-435584217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49682&attempt_id=1093797e-73c4-4868-8de9-3c827257187b)

Attempted: tests.gitlab

Partial log (click to expand)
```
gitlab: exit status 1
syncing
gitlab: running command: sync
gitlab: exit status 0
test script finished in 2791.82s
cleaning up
killing gitlab (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/fkqy2c7lv4m32hg8nc7qz79jn4vfs7yq-vm-test-run-gitlab
```
