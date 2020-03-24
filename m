From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python27Packages.colorlog: 4.0.2 -> 4.1.0
Date: Tue, 24 Mar 2020 20:52:21 +0000
Message-ID: <83192.c603498512@nixpkgs.nixlore.dev>
In-Reply-To: <83192@nixpkgs.nixlore.dev>
References: <83192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83192#issuecomment-603498512
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @costrouc

``python37Packages.optuna`` test failures
```
============================= test session starts ==============================
platform linux -- Python 3.7.6, pytest-5.3.5, py-1.8.1, pluggy-0.13.1
rootdir: /build/source
collecting 223 items                                                           Fatal Python error: Illegal instruction

Current thread 0x00007ffff7890f40 (most recent call first):
  File "/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/ctypes/__init__.py", line 364 in __init__
  File "/nix/store/fixfg6li3ngh0g30hy97408q2q24zz1b-python3.7-mxnet-1.4.1/lib/python3.7/site-packages/mxnet/base.py", line 204 in _load_lib
  File "/nix/store/fixfg6li3ngh0g30hy97408q2q24zz1b-python3.7-mxnet-1.4.1/lib/python3.7/site-packages/mxnet/base.py", line 213 in <module>
```
