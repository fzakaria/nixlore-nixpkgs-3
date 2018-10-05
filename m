From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: update hash
Date: Fri, 05 Oct 2018 23:28:53 +0000
Message-ID: <47946.c427524638@nixpkgs.nixlore.dev>
In-Reply-To: <47946@nixpkgs.nixlore.dev>
References: <47946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47946#issuecomment-427524638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47946&attempt_id=05cd6aee-d7a1-46bf-9372-0981da304ead)

Attempted: tests.printing

Partial log (click to expand)
```
server: running command: sync
server: exit status 0
4 out of 4 tests succeeded
test script finished in 147.01s
cleaning up
killing client (pid 597)
killing server (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/m8wkr04n2zcyr0n5bb4bxwp84lrnjgqj-vm-test-run-printing
```
