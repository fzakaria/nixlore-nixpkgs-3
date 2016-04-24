From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] NixOS installer tests: Add a test using Gummiboot
Date: Sun, 24 Apr 2016 19:08:42 +0000
Message-ID: <14957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14957
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue #14956. Note that unfortunately doesn't catch the bug in #14902 as that happens only with `nix.package` overridden.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14957
base-commit: 68691d31b1376417e7d822d031de1ccb72c4748a
