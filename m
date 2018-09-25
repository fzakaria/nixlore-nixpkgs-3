From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: fix module and corresponding test
Date: Tue, 25 Sep 2018 14:15:03 +0000
Message-ID: <43844.c424360625@nixpkgs.nixlore.dev>
In-Reply-To: <43844@nixpkgs.nixlore.dev>
References: <43844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43844#issuecomment-424360625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43844&attempt_id=ecc88a13-9ab5-415b-a2d4-7f4301e8e628)

Attempted: tests.gitlab

Partial log (click to expand)
```
gitlab: running command: systemctl --no-pager show "gitlab.service"
gitlab: exit status 0
error: action timed out after -1 seconds at /nix/store/4959zlsg9mdg454k4232awf55ij9xb0d-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 190541.
action timed out after -1 seconds at /nix/store/4959zlsg9mdg454k4232awf55ij9xb0d-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 238, <__ANONIO__> line 190541.
cleaning up
killing gitlab (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/icxxgy0wv11sj472162vz9hqk78glxgi-vm-test-run-gitlab.drv' failed with exit code 255
error: build of '/nix/store/icxxgy0wv11sj472162vz9hqk78glxgi-vm-test-run-gitlab.drv' failed
```
