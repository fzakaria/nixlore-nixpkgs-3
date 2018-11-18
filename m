From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.eyeD3: 0.7.8 -> 0.8.7
Date: Sun, 18 Nov 2018 00:23:12 +0000
Message-ID: <50534.c439657705@nixpkgs.nixlore.dev>
In-Reply-To: <50534@nixpkgs.nixlore.dev>
References: <50534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50534#issuecomment-439657705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50534&attempt_id=2268e0f7-b4bb-4f39-8643-118ae311ad16)

Attempted: gpodder, python27Packages.eyeD3, python36Packages.eyeD3

The following builds were skipped because they don't evaluate on x86_64-darwin: abcde

Partial log (click to expand)
```
Ran 27 tests in 0.063s

OK
Name                    Stmts   Miss  Cover
-------------------------------------------
gpodder/jsonconfig.py      93     48    48%
gpodder/model.py          695    646     7%
gpodder/util.py           832    652    22%
-------------------------------------------
TOTAL                    1620   1346    17%
```
