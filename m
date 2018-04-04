From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Wed, 04 Apr 2018 20:15:13 +0000
Message-ID: <37196.c378730569@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-378730569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=55328115-dbea-402b-98da-433fb66ef54c)

Attempted: python2Packages.pyarrow

Partial log (click to expand)
```
ssssssssssssssssssssssssssssssssssss................s................... [ 64%]
.................s................s.................................ssss [ 65%]
ssssss                                                                   [ 65%]
../../nix/store/v67mrh16nc6169icwhivb2b98l742lqc-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/test_stata.py . [ 65%]
........................................................................ [ 65%]
........................................................................ [ 66%]
........................................................................ [ 66%]
building of '/nix/store/qaan05bxk57cz3gcqn1ykld9v4884p22-python2.7-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/2kzg9brzawbcb3ckc8awvc79m8w68qqy-python2.7-pyarrow-0.9.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2kzg9brzawbcb3ckc8awvc79m8w68qqy-python2.7-pyarrow-0.9.0.drv' failed
```
