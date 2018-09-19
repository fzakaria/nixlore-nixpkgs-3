From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/hibernate: prevent non-deterministic failure on i686
Date: Wed, 19 Sep 2018 08:36:19 +0000
Message-ID: <46882.c422710168@nixpkgs.nixlore.dev>
In-Reply-To: <46882@nixpkgs.nixlore.dev>
References: <46882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46882#issuecomment-422710168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46882&attempt_id=42b61376-b33a-47c4-9c35-aa0ecd7c1a80)

Attempted: tests.hibernate

Partial log (click to expand)
```
syncing
probe: running command: sync
probe: exit status 0
test script finished in 49.61s
cleaning up
killing machine (pid 698)
killing probe (pid 652)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zhab7yx7pzzzvv568g8vrqgbz8dxiscr-vm-test-run-hibernate
```
