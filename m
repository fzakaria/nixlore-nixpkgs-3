From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: include icc profile validation patch
Date: Fri, 05 Oct 2018 21:55:51 +0000
Message-ID: <47937.c427509510@nixpkgs.nixlore.dev>
In-Reply-To: <47937@nixpkgs.nixlore.dev>
References: <47937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47937#issuecomment-427509510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47937&attempt_id=c115719d-9ca3-4183-b23a-40154703fe43)

Attempted: tests.printing

Partial log (click to expand)
```
server: running command: sync
server: exit status 0
4 out of 4 tests succeeded
test script finished in 143.59s
cleaning up
killing client (pid 600)
killing server (pid 612)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/5pvsdz36dlmaljs13siw4m6qikh1jgch-vm-test-run-printing
```
