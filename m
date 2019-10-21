From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcutl fails to evaluate
Date: Mon, 21 Oct 2019 15:03:57 +0000
Message-ID: <71544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71544
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cannot evaluate libcutl on HEAD(0ee02a9d42b5fe1825b0f7cee7a9986bb4ba975d)

**To Reproduce**
Steps to reproduce the behavior:
1. try to build `libcutl`
```
$ nix-build -A libcutl
error: invalid regular expression '([[:digit:]].[[:digit:]]*+).*', at /Users/marsam/code/nix-config/nixpkgs/pkgs/development/libraries/libcutl/default.nix:21:28
(use '--show-trace' to show detailed location information)
```

**Expected behavior**
Able to build `libcutl`

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
I think the offending commit is https://github.com/NixOS/nixpkgs/commit/67aa40139ba

cc: @c0bw3b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71544
