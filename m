From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3 support for Hy
Date: Mon, 06 Apr 2020 20:52:15 +0000
Message-ID: <84510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84510
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Hy is a Lisp dialect that’s embedded in Python. Since Hy transforms its Lisp code into Python abstract syntax tree (AST) objects, you have the whole beautiful world of Python at your fingertips, in Lisp form.

**Description**
The current Hy interpreter only supports the deprecated Python 2 interpreter. As you can see in the following [commit](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/hy/default.nix)

**Metadata**

* homepage URL: https://docs.hylang.org/en/stable/
* source URL: https://github.com/hylang/hy
* license: mit
* platforms: all platforms that run python3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84510
