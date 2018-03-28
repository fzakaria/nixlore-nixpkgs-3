From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.0.1 -> 2.3.1
Date: Wed, 28 Mar 2018 16:05:35 +0000
Message-ID: <38000.c376942225@nixpkgs.nixlore.dev>
In-Reply-To: <38000@nixpkgs.nixlore.dev>
References: <38000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38000#issuecomment-376942225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38000&attempt_id=386ea158-5030-4158-93e6-aa02aa7d766f)

Attempted: tests.dovecot

Partial log (click to expand)
```
machine: running command: systemctl --no-pager show "dovecot2.service"
machine: exit status 0
error: unit ‘dovecot2.service’ reached state ‘failed’
unit ‘dovecot2.service’ reached state ‘failed’
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/i906nj4drrrnsl41ww5797q9mpdqfmhf-vm-test-run-dovecot.drv' failed with exit code 255
[31;1merror:[0m build of '/nix/store/i906nj4drrrnsl41ww5797q9mpdqfmhf-vm-test-run-dovecot.drv' failed
```
