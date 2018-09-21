From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/atd: wait for atd to start
Date: Fri, 21 Sep 2018 07:32:06 +0000
Message-ID: <47102.c423441707@nixpkgs.nixlore.dev>
In-Reply-To: <47102@nixpkgs.nixlore.dev>
References: <47102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47102#issuecomment-423441707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47102&attempt_id=bf45d225-17d7-4edb-88c8-3a92faac3aea)

Attempted: tests.atd

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 109.47s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/lz1z98vg50wfdk8xl3jlj8f1fmravbqf-vm-test-run-atd
```
