From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: configuration ignored with emacs26
Date: Mon, 09 Sep 2019 10:06:17 +0000
Message-ID: <68350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68350
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Emacs26 ignores configuration files located in home. (.emacs.d/init.el).

**To Reproduce**
Steps to reproduce the behavior:
1. update channels to last nixos-unstable
2. install emacs26
3. run emacs

**Observed behavior**
Default configuration is loaded.

**Expected behavior**
Configuration from `.emacs.d/init.el` is loaded.

**Workaround**
use `emacs25`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68350
