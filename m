From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Tue, 17 Apr 2018 07:01:15 +0000
Message-ID: <34296.c381870679@nixpkgs.nixlore.dev>
In-Reply-To: <34296@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#issuecomment-381870679
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you actually run isso? I'm getting
```
Traceback (most recent call last):
  File "/nix/store/52w954yrmbbcip7xlmkjhnrnn2bhv5rp-isso-0.10.6/bin/.isso-wrapped", line 8, in <module>
    from isso import main
  File "/nix/store/52w954yrmbbcip7xlmkjhnrnn2bhv5rp-isso-0.10.6/lib/python2.7/site-packages/isso/__init__.py", line 71, in <module>
    from isso.utils import http, JSONRequest, html, hash
  File "/nix/store/52w954yrmbbcip7xlmkjhnrnn2bhv5rp-isso-0.10.6/lib/python2.7/site-packages/isso/utils/html.py", line 19, in <module>
    import misaka
  File "/nix/store/lpagqxkh49y835a1hi7ci7yhjdjl4sqj-python3.6-misaka-2.1.0/lib/python3.6/site-packages/misaka/__init__.py", line 3, in <module>
    from .api import *
  File "/nix/store/lpagqxkh49y835a1hi7ci7yhjdjl4sqj-python3.6-misaka-2.1.0/lib/python3.6/site-packages/misaka/api.py", line 9, in <module>
    from ._hoedown import lib, ffi
ImportError: No module named _hoedown
```
