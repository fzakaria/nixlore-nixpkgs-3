From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] django: Adds pypyPackages.django_1_7
Date: Mon, 09 Mar 2015 12:58:53 +0000
Message-ID: <6729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6729
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the latest stable release of Django (1.7.5) to `pypyPackages` as `django_1_7`.

Does not change the `pypyPackages.django` from `django_1_6` to `django_1_7` as I don't know whether that would break something (this is my first PR to nixpkgs).

Tested by running in nixpkgs root dir:

```
$ nix-build -A pypyPackages.django_1_7
/nix/store/rx1w6kzh4b1p1m4dkdcal01sxklcvpvf-pypy2.5-Django-1.7.5
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6729
base-commit: 7b2adc0039e9eb3668cefdf8c4143a15e88e3807
