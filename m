From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] xcbuild refactor
Date: Mon, 09 Jul 2018 15:32:18 +0000
Message-ID: <43256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43256
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactors xcbuild to better emulate the real Xcodebuild. Hoping to use this to get rid of some of the "no-xcode" patches that exist in Nixpkgs.

I have a branch with some fixes for bazel as well but want to get these infrastructure things included first.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43256
base-commit: 63aed85367d62a5126e7ecbf81adf41b18b90391
