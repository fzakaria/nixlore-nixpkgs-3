From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Wed, 04 Apr 2018 21:15:16 +0000
Message-ID: <37196.c378747569@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-378747569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=6c42e753-b4a5-4ab5-bd9f-a08e66814411)

Attempted: python2Packages.pyarrow

Partial log (click to expand)
```
ss......s........................sss.....ss......s.........ss..s..s..... [ 58%]
...s............sssssssssssssssssssssssssssssssssssssss...ss............ [ 58%]
...s.........s.................................ss........ss....sssssssss [ 59%]
sssssssssssssssssssssssssssss...................................ss...... [ 59%]
.............................ssssssssssssssssssssssssssssssssssssssss.xs [ 60%]
.ss                                                                      [ 60%]
../../nix/store/v67mrh16nc6169icwhivb2b98l742lqc-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/test_html.py . [ 60%]
building of '/nix/store/qaan05bxk57cz3gcqn1ykld9v4884p22-python2.7-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/v833wnlxxk18fhgrggb9n3gdvyqqz34y-python2.7-pyarrow-0.9.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/v833wnlxxk18fhgrggb9n3gdvyqqz34y-python2.7-pyarrow-0.9.0.drv' failed
```
