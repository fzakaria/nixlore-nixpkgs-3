From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lib/trivial: add assertMsg and assertMsgOneOf
Date: Thu, 26 Jul 2018 18:47:43 +0000
Message-ID: <44136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44136
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a cute little trick to make nix print an error message if an assertion fails.
It was lingering in my local repo for quite some time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44136
base-commit: 6e7b11dbb631d651ef1a84528a66418979ff85a6
