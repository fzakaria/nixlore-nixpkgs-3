From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform: Wrap PATH of propagatedBuildInputs
Date: Wed, 28 Mar 2018 02:13:37 +0000
Message-ID: <37861.c376737014@nixpkgs.nixlore.dev>
In-Reply-To: <37861@nixpkgs.nixlore.dev>
References: <37861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37861#issuecomment-376737014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37861&attempt_id=98e72bee-4a31-46c4-bd1c-3e39786e0d5d)

Attempted: terraform

Partial log (click to expand)
```
tests/cover/test_shrinking_limits.py .                                   [ 71%]
tests/cover/test_simple_characters.py .............                      [ 72%]
building of '/nix/store/cmdvps6qj283gnmkc71wrbay5bvb47s7-python2.7-hypothesis-3.45.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/pr4yqchn2cd2kgmlp90acrgk3zbs9l80-python2.7-cryptography-2.1.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/giz8r2sap24pb49399w5s83as9pydk7m-python2.7-paramiko-2.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/083yqs4xivsddkmb9yyzvdasf2b04k84-bazaar-2.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jk90n67apangx4bcrdan4hks3g253n7p-go-1.9.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/58444z5b3pm4758qhclrcqfw1lqrrsjs-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vxyq18lhqjf30mf2wsd1h7fxyq6brnkz-terraform-0.11.4.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vxyq18lhqjf30mf2wsd1h7fxyq6brnkz-terraform-0.11.4.drv' failed
```
