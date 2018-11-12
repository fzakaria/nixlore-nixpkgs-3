From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.cvxopt: 1.2.1 -> 1.2.2
Date: Mon, 12 Nov 2018 23:50:21 +0000
Message-ID: <49994.c438074516@nixpkgs.nixlore.dev>
In-Reply-To: <49994@nixpkgs.nixlore.dev>
References: <49994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49994#issuecomment-438074516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49994&attempt_id=e82e4a97-631e-4146-80c5-d19030cb2298)

Attempted: python36Packages.cvxopt, suitesparse

Partial log (click to expand)
```
removing redundant constraint 'LF1100B4'
removing redundant constraint 'LF1100B5'
removing redundant constraint 'LF1102B1'
removing redundant constraint 'LF1102B2'
removing redundant constraint 'LF1102B3'
removing redundant constraint 'LF1102B4'
removing redundant constraint 'LF1200B1'
removing redundant constraint 'LF1201B1'
builder for '/nix/store/db1wan6jvq090l742q0lx8jymwqys4l1-python3.6-cvxopt-1.2.2.drv' failed with exit code 1
error: build of '/nix/store/db1wan6jvq090l742q0lx8jymwqys4l1-python3.6-cvxopt-1.2.2.drv' failed
```
