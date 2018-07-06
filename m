From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Fri, 06 Jul 2018 17:05:52 +0000
Message-ID: <42918.c403092695@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-403092695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42918&attempt_id=320c8510-b1cb-489b-a99e-d73b4d2c7d28)

Attempted: python3.pkgs.cvxopt

Partial log (click to expand)
```
21: -3.1605e+02 -3.1621e+02  2e+00  4e-06  3e-04  5e-03
22: -3.1548e+02 -3.1553e+02  7e-01  1e-06  8e-05  1e-03
23: -3.1537e+02 -3.1540e+02  5e-01  7e-07  5e-05  9e-04
24: -3.1536e+02 -3.1540e+02  9e-01  9e-07  7e-05  2e-03
25: -3.1533e+02 -3.1536e+02  5e-01  7e-07  6e-05  1e-03
26: -3.1515e+02 -3.1517e+02  3e-01  3e-07  2e-05  7e-04
27: -3.1503e+02 -3.1504e+02  3e-02  3e-08  2e-06  8e-05
28: -3.1502e+02 -3.1502e+02  3e-04  3e-10  3e-08  8e-07
29: -3.1502e+02 -3.1502e+02  3e-06  3e-12  3e-10  8e-09
Optimal solution found.
```
