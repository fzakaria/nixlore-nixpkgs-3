From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.5 -> 0.33.6
Date: Fri, 05 Oct 2018 01:10:00 +0000
Message-ID: <47880.c427216415@nixpkgs.nixlore.dev>
In-Reply-To: <47880@nixpkgs.nixlore.dev>
References: <47880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47880#issuecomment-427216415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47880&attempt_id=765f6859-c4d0-4bfd-baf3-24ceb098c7eb)

Attempted: tests.matrix-synapse

Partial log (click to expand)
```
serversqlite: exit status 0
serverpostgres: running command: sync
serverpostgres: exit status 0
test script finished in 142.40s
cleaning up
killing serversqlite (pid 597)
killing serverpostgres (pid 608)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/smsbxqydxpf38hnc5sj71hikjxm3j21h-vm-test-run-matrix-synapse
```
