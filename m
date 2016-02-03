From: "erikryb" <erikryb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add miniball package and fix haskell-miniball by adding the miniball package as dependency
Date: Wed, 03 Feb 2016 17:41:20 +0000
Message-ID: <12805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12805
X-GitHub-Login: erikryb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added the miniball package, a C++ library for calculating the smallest enclosing ball of a set of points. I then fixed the haskell-miniball package, a haskell binding, by adding this package as a dependency.

I have tested this, and it works on my machine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12805
base-commit: 4c57b932ab42be3f36663ceeb54df08dadc46f67
