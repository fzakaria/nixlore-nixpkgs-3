From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] solvespace: remove
Date: Sat, 06 May 2017 22:37:38 +0000
Message-ID: <25569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25569
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm the current maintainer of solvespace. The version in nixpkgs is a very outdated port that should have never been merged by then-maintainer in the state that it was in, and is completely unusable for real-world work. Since I do not use NixOS, I cannot provide an updated recipe. However, on multiple occasions people ran this broken port with the expectation that it is usable software, and at least I'd like to prevent that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25569
base-commit: 63f49211371c536c9e999bc78ce3b1a71933b6d0
