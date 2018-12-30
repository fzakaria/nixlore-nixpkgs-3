From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_arrow-cpp:_don=E2=80=99t_expose_gtest=5Fstatic?=
Date: Sun, 30 Dec 2018 22:58:01 +0000
Message-ID: <53090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53090
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

gtest_static shouldn't be a top level attribute. It's really a hack to support arrow-cpp, so don't expose it for other packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53090
base-commit: 15681afe9caa3b54d14f2392c817bf657c0aa4be
