From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sbt: use sbt-launcher-package.
Date: Fri, 25 Sep 2015 15:07:38 +0000
Message-ID: <10062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10062
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the sbt package to use the official package for sbt instead of an ad-hoc wrapper of the ivy build.  This package uses the launcher script from `sbt-launcher-package` which is also used in the debian, rpm, windows packages, and the arch linux package (i.e. by everyone as far as I can tell).

In particular, per-project `.sbtopts` files are supported now.

cc @rickynils

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10062
base-commit: 6b096582df2b058166dce2a49c26b4a2802abece
