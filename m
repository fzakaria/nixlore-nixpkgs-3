From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imbalanced-learn: 0.3.2 -> 0.3.3, fix build
Date: Sat, 31 Mar 2018 21:38:33 +0000
Message-ID: <38245.c377725319@nixpkgs.nixlore.dev>
In-Reply-To: <38245@nixpkgs.nixlore.dev>
References: <38245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38245#issuecomment-377725319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38245&attempt_id=3d139981-77bb-45be-97fe-f977a90f10be)

Attempted: python27Packages.imbalanced-learn, python36Packages.imbalanced-learn

Partial log (click to expand)
```
........................................................................ [ 67%]
................................................................         [ 68%]
../../nix/store/v67mrh16nc6169icwhivb2b98l742lqc-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/formats/test_printing.py . [ 68%]
......sssss                                                              [ 68%]
../../nix/store/v67mrh16nc6169icwhivb2b98l742lqc-python2.7-pandas-0.22.0/lib/python2.7/site-packages/pandas/tests/io/formats/test_style.py . [ 68%]
building of '/nix/store/qaan05bxk57cz3gcqn1ykld9v4884p22-python2.7-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/gm853kvwibpnc5l24pgfypdkcqvzxsxv-python2.7-imbalanced-learn-0.3.3.drv': 2 dependencies couldn't be built
building of '/nix/store/qs99hvyac7xkv7fzazgqwlhxkvkc0rc1-python3.6-pandas-0.22.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/mxgbrhmla632fjrzn525b9m7qi0wdpqh-python3.6-imbalanced-learn-0.3.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gm853kvwibpnc5l24pgfypdkcqvzxsxv-python2.7-imbalanced-learn-0.3.3.drv', '/nix/store/mxgbrhmla632fjrzn525b9m7qi0wdpqh-python3.6-imbalanced-learn-0.3.3.drv' failed
```
