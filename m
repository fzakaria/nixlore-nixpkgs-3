From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: Make systemd journals available from the host
Date: Sat, 13 Oct 2018 18:12:15 +0000
Message-ID: <47975.c429563320@nixpkgs.nixlore.dev>
In-Reply-To: <47975@nixpkgs.nixlore.dev>
References: <47975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47975#issuecomment-429563320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47975&attempt_id=952cbf4a-17f4-45b8-bb8c-b2bdb2698aeb)

Attempted: tests.containers-tmpfs, tests.containers-imperative

The following builds were skipped because they don't evaluate on aarch64-linux: tests.containers-host

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
test script finished in 52.30s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/gchmmi9hss36skvh700ys9m6g8148hc0-vm-test-run-containers-tmpfs
/nix/store/lyccb0qig9kmjbkz0k14q136bsafz791-vm-test-run-containers-imperative
```
