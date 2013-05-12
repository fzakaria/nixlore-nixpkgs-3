From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-scipy doesn't register properly in python's searchpatch
Date: Sun, 12 May 2013 15:13:28 +0000
Message-ID: <528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

installing python-scipy with nix-env, it properly shows up in ~/.nix-profile/lib/python2.7/site-packages/scipy. but in ipython i see the following:

In [1]: import scipy
...
ImportError: No module named scipy

if i set PYTHONPATH=~/.nix-profile/lib/python2.7/site-packages, it works as expected. is this how it's supposed to work?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528
