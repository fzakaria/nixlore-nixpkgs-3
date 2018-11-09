From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.cvxopt: 1.2.1 -> 1.2.2
Date: Fri, 09 Nov 2018 07:43:35 +0000
Message-ID: <49994.c437276678@nixpkgs.nixlore.dev>
In-Reply-To: <49994@nixpkgs.nixlore.dev>
References: <49994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49994#issuecomment-437276678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49994&attempt_id=c98f24c9-f81e-4030-9fcd-cd2b3f17490f)

Attempted: python36Packages.cvxopt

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
builder for '/nix/store/zx2sg6xf9ifkwsp7wsj7vya6i1k30023-python3.6-cvxopt-1.2.2.drv' failed with exit code 1
error: build of '/nix/store/zx2sg6xf9ifkwsp7wsj7vya6i1k30023-python3.6-cvxopt-1.2.2.drv' failed
```
