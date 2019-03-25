From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.isort: 4.3.4 -> 4.3.15
Date: Mon, 25 Mar 2019 14:33:51 +0000
Message-ID: <56884.c476223459@nixpkgs.nixlore.dev>
In-Reply-To: <56884@nixpkgs.nixlore.dev>
References: <56884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56884#issuecomment-476223459
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I got
```
builder for '/nix/store/cm8qmxfbl5b96wjmn08pkgb76kxcby1n-python2.7-pytest-isort-0.3.1.drv' failed with exit code 1; last 10 log lines:
  E           and: u'=========================== 1 passed in 0.02 seconds ==========================='
  E           and: u''
  E       remains unmatched: '*test_incorrectly_sorted*FAILED*'
  
  /build/pytest-isort-0.3.1/test_isort.py:123: Failed
  ========================== deprecated python version ===========================
  You are using Python 2.7.15, which will no longer be supported in pytest 5.0
  For more information, please read:
    https://docs.pytest.org/en/latest/py27-py34-deprecation.html
  ====================== 1 failed, 8 passed in 0.85 seconds ======================
```
locally. Still investigating why.
