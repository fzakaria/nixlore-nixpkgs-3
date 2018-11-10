From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 3.1.2 -> 3.1.3
Date: Sat, 10 Nov 2018 12:58:21 +0000
Message-ID: <50164.c437582136@nixpkgs.nixlore.dev>
In-Reply-To: <50164@nixpkgs.nixlore.dev>
References: <50164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50164#issuecomment-437582136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50164&attempt_id=03d51dcb-e0b4-46b8-894f-0dd3baf26310)

Attempted: python36Packages.mpi4py

Partial log (click to expand)
```
capable network such as Infiniband.
--------------------------------------------------------------------------
....s........................................ssssssss.........................................................................................................................................................................................................................................................ssssssssssssssssssssssss..........................................................ss...................................................................ssssssssssss............................................................sss....................s............................................sssss..........................................................................................................................................ssssss...........ssssss......s...s........................................................................................................................................s...ss............ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss.........................................ss.........................................ssssssssssssssssssssssssssssssssssssss
----------------------------------------------------------------------
Ran 1134 tests in 3.764s

OK (skipped=201)
[localhost:01373] 7 more processes have sent help message help-osc-pt2pt.txt / mpi-thread-multiple-not-supported
[localhost:01373] Set MCA parameter "orte_base_help_aggregate" to 0 to see all help / error messages
/nix/store/k0s3srpanljsq8x18vwhwcl9ppn8l00q-python3.6-mpi4py-3.0.0
```
