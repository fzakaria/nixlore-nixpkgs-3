From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.6 -> 1.1.7
Date: Sun, 12 Aug 2018 19:35:36 +0000
Message-ID: <44933.c412366468@nixpkgs.nixlore.dev>
In-Reply-To: <44933@nixpkgs.nixlore.dev>
References: <44933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44933#issuecomment-412366468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44933&attempt_id=58f48a4a-59e0-44d7-8ef7-930b2240bf8a)

Attempted: tests.borgbackup

Partial log (click to expand)
```
server# [   23.138283] systemd[1]: Removed slice User Slice of borg.
client: exit status 0
3 out of 3 tests succeeded
test script finished in 24.11s
cleaning up
killing server (pid 600)
killing client (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/izspdg8w17fjk7g7wwdfcf4zrhf6qmjq-vm-test-run-borgbackup
```
