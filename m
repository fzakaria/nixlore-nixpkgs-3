From: "willprice" <willprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] entr: add build script
Date: Fri, 04 Sep 2015 19:08:35 +0000
Message-ID: <9662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9662
X-GitHub-Login: willprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[entr](http://entrproject.org/) is a project to execute arbitrary commands when a file changes, great for implementing ad-hoc auto triggering test runners.

This is my first nixpkg so please let me know if I've committed any atrocities!

I've tested the output using

```
$ nix-build pks/top-level/all-packages.nix -A entr
```

and made sure the resulting binary, `result/bin/entr`, worked correctly.

Cheers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9662
base-commit: c985530a25125a587af2a6b4f02f2d1efb83c765
