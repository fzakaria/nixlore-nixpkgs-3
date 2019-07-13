From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.scikit-tda: init at 0.0.4
Date: Sat, 13 Jul 2019 21:31:59 +0000
Message-ID: <64689.c511155221@nixpkgs.nixlore.dev>
In-Reply-To: <64689@nixpkgs.nixlore.dev>
References: <64689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64689#issuecomment-511155221
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting - `umap-learn` (both py27 and py37) on macos 10.13 gives me

```
running install tests
....................................................F.......................
======================================================================
FAIL: umap.tests.test_umap.test_umap_transform_on_iris
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/7zlrb2lkq5rv24x4a60vjpli2b9hl712-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/case.py", line 197, in runTest
    self.test(*self.arg)
  File "/private/tmp/nix-build-python3.7-umap-learn-0.3.9.drv-0/source/umap/tests/test_umap.py", line 767, in test_umap_transform_on_iris
    trust),
AssertionError: 0.889159891598916 not greater than or equal to 0.89 : Insufficiently trustworthy transform foriris dataset: 0.889159891598916
```

Which... I'm not sure what to do about 🤷‍♂
