From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: fix mixed tab/space indents, trailing whitespace, etc
Date: Sat, 11 Mar 2017 22:51:19 +0000
Message-ID: <23768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23768
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix style seems to have settled on not using spaces between bound
variable names and the lambda : so I also tried to make those somewhat
more consistent throughout.

There should be zero net effect from this patch. Only whitespace changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23768
base-commit: 3ea16e98b4722a86ccc38939100390b7abdfe72e
