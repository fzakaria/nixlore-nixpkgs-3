From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/containers-imperative: fix on i686
Date: Wed, 19 Sep 2018 06:51:59 +0000
Message-ID: <46874.c422677475@nixpkgs.nixlore.dev>
In-Reply-To: <46874@nixpkgs.nixlore.dev>
References: <46874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46874#issuecomment-422677475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46874&attempt_id=e7d82764-e0a2-4998-8a37-4f714cae175f)

Attempted: tests.containers-imperative

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 100.54s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/hgqn54lshzjyw9gqyjha705sqiyxy67v-vm-test-run-containers-imperative
```
