From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.cvxopt: 1.2.1 -> 1.2.2
Date: Mon, 12 Nov 2018 23:40:57 +0000
Message-ID: <49994.c438071830@nixpkgs.nixlore.dev>
In-Reply-To: <49994@nixpkgs.nixlore.dev>
References: <49994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49994#issuecomment-438071830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49994&attempt_id=2f46452b-3560-43e4-b0bd-c43c7e708177)

Attempted: python36Packages.cvxopt, suitesparse

Partial log (click to expand)
```
23: -3.1537e+02 -3.1540e+02  5e-01  7e-07  5e-05  9e-04
24: -3.1536e+02 -3.1540e+02  9e-01  9e-07  7e-05  2e-03
25: -3.1533e+02 -3.1536e+02  5e-01  7e-07  6e-05  1e-03
26: -3.1515e+02 -3.1517e+02  3e-01  3e-07  2e-05  7e-04
27: -3.1503e+02 -3.1504e+02  3e-02  3e-08  2e-06  8e-05
28: -3.1502e+02 -3.1502e+02  3e-04  3e-10  3e-08  8e-07
29: -3.1502e+02 -3.1502e+02  3e-06  3e-12  3e-10  8e-09
Optimal solution found.
/nix/store/11zvbpdga7yh2mkx6jb5acax1xylim8i-python3.6-cvxopt-1.2.2
/nix/store/ggh3f0kgm987ccryhwxspzzal0jr6jrb-suitesparse-5.3.0
```
