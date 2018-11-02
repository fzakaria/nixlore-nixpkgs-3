From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: refactor and fix test
Date: Fri, 02 Nov 2018 21:38:19 +0000
Message-ID: <49658.c435516840@nixpkgs.nixlore.dev>
In-Reply-To: <49658@nixpkgs.nixlore.dev>
References: <49658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49658#issuecomment-435516840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49658&attempt_id=b265ec56-f762-40a9-9cff-4e8a43d64c34)

Attempted: tests.gitlab

Partial log (click to expand)
```
gitlab: running command: systemctl --no-pager show "gitlab.service"
gitlab: exit status 0
error: unit ‘gitlab.service’ reached state ‘failed’
unit ‘gitlab.service’ reached state ‘failed’
cleaning up
killing gitlab (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/fs8scd3cp243shaic6c55yc2vjyasswf-vm-test-run-gitlab.drv' failed with exit code 255
error: build of '/nix/store/fs8scd3cp243shaic6c55yc2vjyasswf-vm-test-run-gitlab.drv' failed
```
