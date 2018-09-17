From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Minor documentation nitpick: Python development mode
Date: Mon, 17 Sep 2018 09:13:37 +0000
Message-ID: <46775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46775
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The documentation for Python development mode says:

> If we create a shell.nix file which calls buildPythonPackage, and if src is a local source, and if the local source has a setup.py, then development mode is activated.

This sounds like you need a `shell.nix` file and you need to use `buildPythonPackage`. But is that really true? I have a project that only has a `default.nix` and uses `buildPythonApplication` and it still seems to call `setup.py develop`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46775
