From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: 3.4.0 -> 3.4.1
Date: Sun, 28 Oct 2018 22:42:52 +0000
Message-ID: <49277.c433749183@nixpkgs.nixlore.dev>
In-Reply-To: <49277@nixpkgs.nixlore.dev>
References: <49277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49277#issuecomment-433749183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49277&attempt_id=d3d3e0b3-66f7-4ce8-8fc8-751947bc3fd1)

Attempted: todoman

Partial log (click to expand)
```
todoman/model.py             463     28    94%   231, 470-472, 710-716, 728, 753-757, 822, 834, 844, 947-951, 954-955, 958-964
todoman/version.py             1      0   100%
todoman/widgets.py            94      0   100%
--------------------------------------------------------
TOTAL                       1163    120    90%


=============== 104 passed, 4 skipped, 2 xfailed in 7.82 seconds ===============
pytestcachePhase
/nix/store/w2i2h8kqb7llahf28hpgzn4qfl4fbjcg-todoman-3.4.1
```
