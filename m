From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: 3.4.0 -> 3.4.1
Date: Sun, 28 Oct 2018 22:37:08 +0000
Message-ID: <49277.c433748510@nixpkgs.nixlore.dev>
In-Reply-To: <49277@nixpkgs.nixlore.dev>
References: <49277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49277#issuecomment-433748510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49277&attempt_id=0b6f5a5e-afe6-4f6e-91e2-7cadd841c7aa)

Attempted: todoman

Partial log (click to expand)
```
todoman/model.py             463     28    94%   231, 470-472, 710-716, 728, 753-757, 822, 834, 844, 947-951, 954-955, 958-964
todoman/version.py             1      0   100%
todoman/widgets.py            94      0   100%
--------------------------------------------------------
TOTAL                       1163    120    90%


============== 104 passed, 4 skipped, 2 xfailed in 16.10 seconds ===============
pytestcachePhase
/nix/store/a1jmz1dwnp8iqxzf7dd4s8x2dkh40v97-todoman-3.4.1
```
