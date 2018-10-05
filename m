From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: update hash
Date: Fri, 05 Oct 2018 23:31:11 +0000
Message-ID: <47946.c427524979@nixpkgs.nixlore.dev>
In-Reply-To: <47946@nixpkgs.nixlore.dev>
References: <47946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47946#issuecomment-427524979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47946&attempt_id=d55a0f47-0231-4f39-a034-f53a5e017374)

Attempted: tests.printing

Partial log (click to expand)
```
server: running command: sync
server: exit status 0
4 out of 4 tests succeeded
test script finished in 201.29s
cleaning up
killing client (pid 631)
killing server (pid 644)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/rwkyr7yaciw2d3f53mncwswcv5zsiz7p-vm-test-run-printing
```
