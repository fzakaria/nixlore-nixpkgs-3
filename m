From: "desiderius" <desiderius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.falcon: removes dependencies
Date: Wed, 17 Feb 2016 13:47:29 +0000
Message-ID: <13068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13068
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependencies needed for the unit tests are removed because there is a circular dependency between `testtools 2.0`  and`fixtures 1.3` that prevents a successful build.

Tested with Python 2.7, Python 3.4 & Python 3.5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13068
base-commit: 800fdcfa11650d8699e8466e87fa2e0566f0d1f8
