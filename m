From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] django: Adds pypyPackages.django_1_7 (1.7.6)
Date: Tue, 10 Mar 2015 09:56:23 +0000
Message-ID: <6738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6738
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the latest stable release of Django (1.7.6) to pypyPackages as django_1_7.

Does not change the pypyPackages.django from django_1_6 to django_1_7.

Tested by running in nixpkgs root dir:

```
$ nix-build -A pypyPackages.django_1_7
/nix/store/pdbbx083kicp0zz7mlcbk5mvgmdzqgsp-pypy2.5-Django-1.7.6
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6738
base-commit: ed75d612d6d6cf1b2e75360eb52ae6aa79b24c69
