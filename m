From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: Add a function to filter sources by regular expressions.
Date: Fri, 17 Feb 2017 19:00:16 +0000
Message-ID: <22912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22912
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Branch as discussed on the mailing list @basvandijk. Discussion points:

* If we following the one existing naming example `sourceFilesBySuffices` this should be called `sourceFilesByRegexes` but I find that quite untypeable.
* I can't figure out how to add or run tests in lib/tests.nix - any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22912
base-commit: e67416f7e2685ab6136863f96545a1c22f8a23cd
