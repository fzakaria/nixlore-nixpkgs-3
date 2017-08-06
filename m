From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] fix `hoogleLocal` and `hoogle.nix` WIP
Date: Sun, 06 Aug 2017 20:32:12 +0000
Message-ID: <27991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27991
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The location of haddocks changed once again, `hoogle.nix` broke once again.
This intends to solve the problem by replacing the globbing shell code with a direct identifier and some nixexpr-level logic.

There are still a few TODOs in the code that need feedback by @cleverca22 and @peti if possible. See commit messages and diff.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27991
base-commit: 19c64b57d576ba21504521cfaa17784b3fe47c74
