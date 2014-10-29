From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Cleanups of legacy gst-python package
Date: Wed, 29 Oct 2014 18:39:18 +0000
Message-ID: <4721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4721
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two commits
1. Replace the `pygtk` dependency by `pygobject`, this reduces the total amount of dependencies necessary.
2. Adds a patch that disables the Preroll.testFake test case since it fails due to a [bug in pygobject](https://bugzilla.gnome.org/show_bug.cgi?id=692479).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4721
base-commit: 1b68c7b1345b7e41114dfac369a6283a697add59
