From: "zhou13" <zhou13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python: can not use imperatively installed packages as libraries
Date: Sun, 25 Oct 2015 08:50:55 +0000
Message-ID: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597
X-GitHub-Login: zhou13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.  `nix-env -i python2.7 python2.7-numpy`
2.  open `python2.7`
3. `import numpy`

I got
```
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ImportError: No module named numpy
```
Is this expected?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10597
