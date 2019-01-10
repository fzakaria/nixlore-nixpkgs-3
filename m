From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable numpy on pypy
Date: Thu, 10 Jan 2019 12:38:22 +0000
Message-ID: <53752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53752
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numpy now supports pypy. However, one of it's dependencies, funcsigs, has it's test runner broken on pypy3 (the package itself works). Please use Gentoo's patch for funcsigs on pypy3 and reenable pypy for numpy.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53752
