From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mathics: Fix unit tests
Date: Tue, 08 Sep 2015 05:07:35 +0000
Message-ID: <9712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9712
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled two tests that require a preinstalled build of Mathics to work, which is incompatible with the way nix runs them.  They're also not the most important tests in the world.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9712
base-commit: 246665230927f4e3bf3090c161f42725a831561e
