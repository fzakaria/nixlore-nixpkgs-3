From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: wait for xdotool to succeed
Date: Thu, 26 Apr 2018 18:12:50 +0000
Message-ID: <39473.c384737898@nixpkgs.nixlore.dev>
In-Reply-To: <39473@nixpkgs.nixlore.dev>
References: <39473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39473#issuecomment-384737898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39473&attempt_id=eef43382-f79a-4fa0-b079-57ff920851ac)

Attempted: tests.keymap.dvorak

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 25.02s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/hjdlibmf773jhbx3sq18xk3b7n0ahiar-vm-test-run-keymap-dvorak
```
