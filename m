From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: improve keymap tests
Date: Tue, 24 Apr 2018 09:36:04 +0000
Message-ID: <39400.c383868523@nixpkgs.nixlore.dev>
In-Reply-To: <39400@nixpkgs.nixlore.dev>
References: <39400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39400#issuecomment-383868523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39400&attempt_id=596ac673-bf03-413d-8623-ec3e92788c80)

Attempted: tests.keymap.colemak

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 18.36s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/a3j8c8clkqdvklalzjzmk9d5bkxw2dhi-vm-test-run-keymap-colemak
```
