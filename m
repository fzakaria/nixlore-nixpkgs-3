From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.eyeD3: 0.7.8 -> 0.8.7
Date: Sun, 18 Nov 2018 00:23:00 +0000
Message-ID: <50534.c439657697@nixpkgs.nixlore.dev>
In-Reply-To: <50534@nixpkgs.nixlore.dev>
References: <50534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50534#issuecomment-439657697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50534&attempt_id=d95fdfed-ae30-4a9f-a0a1-fac29aeef1aa)

Attempted: abcde, gpodder, python27Packages.eyeD3, python36Packages.eyeD3

Partial log (click to expand)
```
-------------------------------------------
gpodder/jsonconfig.py      93     48    48%
gpodder/model.py          695    646     7%
gpodder/util.py           832    652    22%
-------------------------------------------
TOTAL                    1620   1346    17%
/nix/store/yy634nahp5ff0pqfbni2jgpz7izbprcc-abcde-2.9.2
/nix/store/y4hpwjqml4953qnim1cckabn8pcww3m3-gpodder-3.10.5
/nix/store/fib88gii57rca639fapy0pdc6nyzwx4d-python2.7-eyeD3-0.8.7
/nix/store/wv6darq41nsy6p2sb09nhvd1i9z526p9-python3.6-eyeD3-0.8.7
```
