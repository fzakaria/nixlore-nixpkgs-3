From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/prosody: use sqlite database
Date: Sat, 22 Sep 2018 20:30:43 +0000
Message-ID: <47185.c423771193@nixpkgs.nixlore.dev>
In-Reply-To: <47185@nixpkgs.nixlore.dev>
References: <47185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47185#issuecomment-423771193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47185&attempt_id=2820f9fa-d0f0-4f7c-b036-f0d3650a9e44)

Attempted: tests.prosody

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 75.83s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/00zsky462qsrgknf4ly9f8snx0ghp44c-vm-test-run-prosody
```
