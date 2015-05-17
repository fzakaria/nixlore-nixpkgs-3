From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python 2 and scipy special at 15.06pre62649.f93a8ee
Date: Sun, 17 May 2015 13:08:59 +0000
Message-ID: <7870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7870
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get an error when trying to import scipy.special (this is needed for graph-tool).
```
[joelmo@jmdesk:~]$ python -c 'import scipy.special'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/home/joelmo/.nix-profile/lib/python2.7/site-packages/scipy/special/__init__.py", line 546, in <module>
    from ._ufuncs import *
ImportError: /home/joelmo/.nix-profile/lib/python2.7/site-packages/scipy/special/_ufuncs.so: undefined symbol: PyUnicode
UCS2_DecodeUTF8
```
Could this be related to change 380bd3f48?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7870
