From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asgiref: 2.2.0 -> 2.3.2
Date: Mon, 06 Aug 2018 19:25:49 +0000
Message-ID: <44563.c410824786@nixpkgs.nixlore.dev>
In-Reply-To: <44563@nixpkgs.nixlore.dev>
References: <44563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44563#issuecomment-410824786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44563&attempt_id=6751d24d-07cc-4f72-bd6c-33494f486773)

Attempted: python3.pkgs.asgiref

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.asgiref

Partial log (click to expand)
```
rootdir: /build/source, inifile: setup.cfg
plugins: asyncio-0.8.0
collected 12 items

tests/test_sync.py .........                                             [ 75%]
tests/test_testing.py .                                                  [ 83%]
tests/test_wsgi.py ..                                                    [100%]

========================== 12 passed in 5.27 seconds ===========================
/nix/store/5s49idifhy5cfmzqsfnbxky595305pla-python3.6-asgiref-2.3.2
```
