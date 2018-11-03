From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 11.4.3 -> 11.4.4
Date: Sat, 03 Nov 2018 01:34:59 +0000
Message-ID: <49663.c435550788@nixpkgs.nixlore.dev>
In-Reply-To: <49663@nixpkgs.nixlore.dev>
References: <49663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49663#issuecomment-435550788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49663&attempt_id=5cdf2b0b-7dd4-4875-81fc-ef944e53b1fe)

Attempted: tests.gitlab

Partial log (click to expand)
```
gitlab: exit status 1
syncing
gitlab: running command: sync
gitlab: exit status 0
test script finished in 1548.63s
cleaning up
killing gitlab (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/kk501hkmqa9zp9xa0h67gjvkiv6rdwqz-vm-test-run-gitlab
```
