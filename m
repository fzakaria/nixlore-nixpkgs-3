From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: update hash
Date: Sat, 06 Oct 2018 00:31:10 +0000
Message-ID: <47946.c427531553@nixpkgs.nixlore.dev>
In-Reply-To: <47946@nixpkgs.nixlore.dev>
References: <47946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47946#issuecomment-427531553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47946&attempt_id=c33e4d6b-2db2-48de-8ef4-6055d4894d3e)

Attempted: tests.printing

Partial log (click to expand)
```
client: running command: sync
client: exit status 0
4 out of 4 tests succeeded
test script finished in 165.34s
cleaning up
killing server (pid 597)
killing client (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/jmlwh4f502b5h44jqgm2h73i7l3ys2q9-vm-test-run-printing
```
