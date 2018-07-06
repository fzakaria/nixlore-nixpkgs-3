From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Fri, 06 Jul 2018 17:03:52 +0000
Message-ID: <42918.c403092208@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-403092208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42918&attempt_id=462217b3-0adb-4c46-bdae-2fc969b7a2a2)

Attempted: python2.pkgs.cvxopt

Partial log (click to expand)
```
Long-step dual simplex will be used
+     0: mip =     not found yet >=              -inf        (1; 0)
+     0: >>>>>  -5.000000000e+00 >=  -5.000000000e+00   0.0% (1; 0)
+     0: mip =  -5.000000000e+00 >=     tree is empty   0.0% (0; 1)
INTEGER OPTIMAL SOLUTION FOUND
....
----------------------------------------------------------------------
Ran 38 tests in 3.210s

OK (skipped=6)
```
