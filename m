From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redmine: refactor, cleanup, bug fix, and add functionality
Date: Thu, 11 Oct 2018 12:43:35 +0000
Message-ID: <48189.c428940709@nixpkgs.nixlore.dev>
In-Reply-To: <48189@nixpkgs.nixlore.dev>
References: <48189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48189#issuecomment-428940709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48189&attempt_id=1e4e91e6-5733-405d-b33f-7e24ec1d6ccf)

Attempted: tests.redmine

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 214.93s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/b446bs7ghdh9xwpgmzmxc6s0qk1imrhh-vm-test-run-redmine
```
