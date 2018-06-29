From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: fix tests
Date: Fri, 29 Jun 2018 06:51:45 +0000
Message-ID: <42753.c401264798@nixpkgs.nixlore.dev>
In-Reply-To: <42753@nixpkgs.nixlore.dev>
References: <42753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42753#issuecomment-401264798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42753&attempt_id=b5f525aa-de2f-4bb6-84c0-7ae9c656b9ea)

Attempted: pythonPackages.salmon-mail, python3Packages.salmon-mail

Partial log (click to expand)
```
salmon/utils.py                  72      7    90%
salmon/view.py                   21      0   100%
-------------------------------------------------
TOTAL                          1469     81    94%
----------------------------------------------------------------------
Ran 122 tests in 6.328s

OK
/nix/store/4r80pbci14fza3w59ap8wqk3myn7fmi4-python2.7-salmon-mail-3.0.1
/nix/store/ihnwc11vvmip9vvclrmwq0y2kjpb7z45-python3.6-salmon-mail-3.0.1
```
