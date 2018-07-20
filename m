From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: fix module and corresponding test
Date: Fri, 20 Jul 2018 18:01:14 +0000
Message-ID: <43844.c406680730@nixpkgs.nixlore.dev>
In-Reply-To: <43844@nixpkgs.nixlore.dev>
References: <43844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43844#issuecomment-406680730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43844&attempt_id=35b39758-cd90-4907-979a-2b6e860ee482)

Attempted: tests.gitlab

Partial log (click to expand)
```
gitlab: running command: systemctl --no-pager show "gitlab.service"
gitlab: exit status 0
error: action timed out after -1 seconds at /nix/store/id0qh30c3rms41b1f4gn3vqb76nhf58y-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 189537.
action timed out after -1 seconds at /nix/store/id0qh30c3rms41b1f4gn3vqb76nhf58y-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 189537.
cleaning up
killing gitlab (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/wxpxsbvp039b6dcb666c2a999zsg71fk-vm-test-run-gitlab.drv' failed with exit code 255
error: build of '/nix/store/wxpxsbvp039b6dcb666c2a999zsg71fk-vm-test-run-gitlab.drv' failed
```
