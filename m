From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages.owl is broken
Date: Fri, 24 Apr 2020 06:01:16 +0000
Message-ID: <85915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85915
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package `ocamlPackages.owl` fails to build. This has been the case since commit 1c8aba83340be3713f68410d1d273a8b15e7e007 from PR #83888.

The error is:

~~~
running tests
 test_runner alias test/runtest (got signal ABRT)
(cd _build/default/test && ./test_runner.exe)
munmap_chunk(): invalid pointer
~~~

Maybe it’s just the test that is broken…

cc @bcdarwin (maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85915
