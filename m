From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.1 -> 2.3.2
Date: Fri, 29 Jun 2018 22:53:23 +0000
Message-ID: <42779.c401493155@nixpkgs.nixlore.dev>
In-Reply-To: <42779@nixpkgs.nixlore.dev>
References: <42779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42779#issuecomment-401493155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42779&attempt_id=8436e866-58df-4cd6-96da-9ff9607836bf)

Attempted: tests.dovecot

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 33.76s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/q6cxbj8hr3jcdkdgl5zbkxw08hn4p1j9-vm-test-run-dovecot
```
