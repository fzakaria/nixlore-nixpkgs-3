From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] FreeBSD support
Date: Wed, 04 Nov 2015 02:00:08 +0000
Message-ID: <10816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10816
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds FreeBSD support by e.g. making bzip2's build-script use `cc` instead of `gcc`. This means that the result may be different for Linux systems that have `cc` linked to `clang` instead of `gcc`.

Not all packages build on FreeBSD yet, but I hope to work on this at NixCon.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10816
base-commit: 35cf6c428f05c522a4987d144c8bd5abe6b2f468
