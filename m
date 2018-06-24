From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfortran: fix darwin build on hydra
Date: Sun, 24 Jun 2018 14:39:18 +0000
Message-ID: <42523.c399761400@nixpkgs.nixlore.dev>
In-Reply-To: <42523@nixpkgs.nixlore.dev>
References: <42523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42523#issuecomment-399761400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42523&attempt_id=f4ae6aa4-637a-4071-843a-3df0122d3c30)

Attempted: gfortran

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/j4sqvcpz13v8anrygg16rpklhx7njsj7-gfortran-7.3.0.drv
  /nix/store/j3f77md132hvwnsm6kfw732p8i5w8y7j-gfortran-wrapper-7.3.0.drv
waiting for locks or build slots...
/nix/store/1amqnm1g8088dj1nn349x75pdbwff99h-gfortran-wrapper-7.3.0
```
