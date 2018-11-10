From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 3.1.2 -> 3.1.3
Date: Sat, 10 Nov 2018 13:08:02 +0000
Message-ID: <50164.c437582719@nixpkgs.nixlore.dev>
In-Reply-To: <50164@nixpkgs.nixlore.dev>
References: <50164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50164#issuecomment-437582719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50164&attempt_id=e2977865-7f0f-4b8f-889b-7281650336ce)

Attempted: python36Packages.mpi4py

Partial log (click to expand)
```
capable network such as Infiniband.
--------------------------------------------------------------------------
....s........................................ssssssss.........................................................................................................................................................................................................................................................ssssssssssssssssssssssss..........................................................ss...................................................................ssssssssssss............................................................sss....................s............................................sssss..........................................................................................................................................ssssss...........ssssss......s...s........................................................................................................................................s...ss............ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss.........................................ss.........................................ssssssssssssssssssssssssssssssssssssss
----------------------------------------------------------------------
Ran 1134 tests in 2.572s

OK (skipped=201)
[Daiderd-Jordans-Mac.local:62564] 7 more processes have sent help message help-osc-pt2pt.txt / mpi-thread-multiple-not-supported
[Daiderd-Jordans-Mac.local:62564] Set MCA parameter "orte_base_help_aggregate" to 0 to see all help / error messages
/nix/store/xa0zhmbb25k6cldldpp3dc1lwgvgg5d0-python3.6-mpi4py-3.0.0
```
