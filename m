From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: fix module and corresponding test
Date: Tue, 25 Sep 2018 13:33:41 +0000
Message-ID: <43844.c424345089@nixpkgs.nixlore.dev>
In-Reply-To: <43844@nixpkgs.nixlore.dev>
References: <43844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43844#issuecomment-424345089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43844&attempt_id=30495380-227f-44d6-9676-702ce384bf7f)

Attempted: tests.gitlab

Partial log (click to expand)
```
gitlab: running command: systemctl --no-pager show "gitlab.service"
gitlab: exit status 0
error: action timed out after -1 seconds at /nix/store/h5g1dpjzjzdk2vk15g18pvsbi5pvrdaq-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 190443.
action timed out after -1 seconds at /nix/store/h5g1dpjzjzdk2vk15g18pvsbi5pvrdaq-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 190443.
cleaning up
killing gitlab (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/m1g5jbkcrznqvph06hjih0i65h7rs680-vm-test-run-gitlab.drv' failed with exit code 255
error: build of '/nix/store/m1g5jbkcrznqvph06hjih0i65h7rs680-vm-test-run-gitlab.drv' failed
```
