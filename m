From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dragonegg: does not build with gcc49
Date: Thu, 03 Sep 2015 02:39:56 +0000
Message-ID: <9624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9624
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://llvm.org/bugs/show_bug.cgi?id=19847

not sure how to handle this? i guess removing (as in this PR) is one option. maybe somebody can figure this out.

/cc @viric

[https://reviewable.io/review_button.png](https://reviewable.io/reviews/nixos/nixpkgs/9624)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9624
base-commit: a906355b8ab404baa20dc167225d57e3120f067d
