From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: refactor and fix test
Date: Fri, 02 Nov 2018 21:39:56 +0000
Message-ID: <49658.c435517215@nixpkgs.nixlore.dev>
In-Reply-To: <49658@nixpkgs.nixlore.dev>
References: <49658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49658#issuecomment-435517215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49658&attempt_id=a54f77f9-dc93-4d01-94bf-2cd483900216)

Attempted: tests.gitlab

Partial log (click to expand)
```
gitlab: running command: systemctl --no-pager show "gitlab.service"
gitlab: exit status 0
error: unit ‘gitlab.service’ reached state ‘failed’
unit ‘gitlab.service’ reached state ‘failed’
cleaning up
killing gitlab (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/bx82zx7pv6x1p50l6f4n0qwynhy0kyap-vm-test-run-gitlab.drv' failed with exit code 255
error: build of '/nix/store/bx82zx7pv6x1p50l6f4n0qwynhy0kyap-vm-test-run-gitlab.drv' failed
```
