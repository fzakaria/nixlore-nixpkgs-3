From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] supercollider: add Emacs support (aka SCEL)
Date: Mon, 28 Apr 2014 03:38:12 +0000
Message-ID: <2426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2426
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current expression for SuperCollider in the repository builds and installs a version of the application which uses a built-in Qt-based IDE, but disables built-in support for using Emacs as an IDE.  This new expression enables that feature and also builds the built-in Qt IDE by default.  I used the current SuperCollider default expression as a staring point, and then modified the proper cmake flag and added the necessary dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2426
base-commit: cb7c920e2493040d7ac82656bf4382f6db87098c
