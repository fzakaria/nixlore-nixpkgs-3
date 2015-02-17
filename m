From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bundler-head: fix sha256
Date: Tue, 17 Feb 2015 23:09:33 +0000
Message-ID: <6409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6409
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully fixes #6326

I worry that fetchgit's current implementation might not be sufficiently deterministic when leaveDotGit is enabled.

[https://reviewable.io/review_button.png](https://reviewable.io/reviews/nixos/nixpkgs/6409)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6409
base-commit: c08716029b1be561967338cb9adce338a67d5d05
