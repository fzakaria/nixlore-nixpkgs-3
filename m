From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add Bugwarrior and its dependencies.
Date: Sun, 16 Nov 2014 17:09:54 +0000
Message-ID: <5007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5007
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull requests has one commit for each package.

This include all dependencies which are needed to get bugwarrior working, including a few patch to fix the test suite of python-bugzilla, and a patch to make sure that we bake-in the dependency of taskwarrior in python-taskw (which is useful for running bugwarrior-pull in a service).

The test dependencies of bugwarrior are not all satisfied yet, but so far it is working fine for bugzilla & github on my computer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5007
base-commit: df19564f8b5907ea28e7da4ac53437671c805348
