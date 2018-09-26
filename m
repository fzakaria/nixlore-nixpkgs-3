From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 3.1.0->3.1.2
Date: Wed, 26 Sep 2018 22:08:05 +0000
Message-ID: <46007.c424885749@nixpkgs.nixlore.dev>
In-Reply-To: <46007@nixpkgs.nixlore.dev>
References: <46007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46007#issuecomment-424885749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46007&attempt_id=d0f270fd-95b0-4893-8327-6d74dbd34022)

Attempted: python36Packages.mpi4py

Partial log (click to expand)
```
capable network such as Infiniband.
--------------------------------------------------------------------------
....s........................................ssssssss.........................................................................................................................................................................................................................................................ssssssssssssssssssssssss..........................................................ss...................................................................ssssssssssss............................................................sss....................s............................................sssss..........................................................................................................................................ssssss...........ssssss......s...s........................................................................................................................................s...ss............ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss.........................................ss.........................................ssssssssssssssssssssssssssssssssssssss
----------------------------------------------------------------------
Ran 1134 tests in 3.741s

OK (skipped=201)
[localhost:01391] 7 more processes have sent help message help-osc-pt2pt.txt / mpi-thread-multiple-not-supported
[localhost:01391] Set MCA parameter "orte_base_help_aggregate" to 0 to see all help / error messages
/nix/store/57bcawilm2x7jhmikki108gps7d8rpl8-python3.6-mpi4py-3.0.0
```
