From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: fix tests
Date: Fri, 29 Jun 2018 06:51:36 +0000
Message-ID: <42753.c401264764@nixpkgs.nixlore.dev>
In-Reply-To: <42753@nixpkgs.nixlore.dev>
References: <42753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42753#issuecomment-401264764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42753&attempt_id=b829c44b-0b21-4c42-a45a-f4d6e15a4e42)

Attempted: pythonPackages.salmon-mail, python3Packages.salmon-mail

Partial log (click to expand)
```
salmon/utils.py                  72      7    90%
salmon/view.py                   21      0   100%
-------------------------------------------------
TOTAL                          1469     81    94%
----------------------------------------------------------------------
Ran 122 tests in 2.770s

OK
/nix/store/3yrbvjn6hzvv3q49sp1cb2kq7ba2h8b2-python2.7-salmon-mail-3.0.1
/nix/store/41gn4grsf4qm5r9lqs9lpjbrph3skwg2-python3.6-salmon-mail-3.0.1
```
