From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Fri, 06 Jul 2018 16:57:28 +0000
Message-ID: <42918.c403090563@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-403090563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42918&attempt_id=78d875bf-a396-4fc9-817f-e88176bb13aa)

Attempted: python2.pkgs.cvxopt

Partial log (click to expand)
```
 h = 2.887313,  w = 5.774627, d = 11.542511.

     pcost       dcost       gap    pres   dres
 0:  0.0000e+00  6.2127e+04  1e+00  1e+00  1e+00
 1: -6.1389e+04  6.7930e+01  1e-02  1e+00  1e-02
 2: -5.5922e+02  6.1534e+01  1e-04  1e-02  1e-04
 3:  5.5319e+01  6.1530e+01  1e-06  1e-04  1e-06
 4:  6.1468e+01  6.1530e+01  1e-08  1e-06  1e-08
 5:  6.1530e+01  6.1530e+01  1e-10  1e-08  1e-10
Optimal solution found.
```
