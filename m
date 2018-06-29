From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: fix tests
Date: Fri, 29 Jun 2018 06:51:41 +0000
Message-ID: <42753.c401264784@nixpkgs.nixlore.dev>
In-Reply-To: <42753@nixpkgs.nixlore.dev>
References: <42753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42753#issuecomment-401264784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42753&attempt_id=a2c95001-c99d-46d3-9e81-8ffdabe883ba)

Attempted: pythonPackages.salmon-mail, python3Packages.salmon-mail

Partial log (click to expand)
```
salmon/utils.py                  72      7    90%
salmon/view.py                   21      0   100%
-------------------------------------------------
TOTAL                          1469     81    94%
----------------------------------------------------------------------
Ran 122 tests in 2.171s

OK
/nix/store/zl6kahb02p17aj2hgr65rm3r1dydhqzb-python2.7-salmon-mail-3.0.1
/nix/store/brq2qiib4z89ivbi12s7rp82mqrp1bp6-python3.6-salmon-mail-3.0.1
```
