From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] Update commit policy for stable release branches
Date: Sun, 26 Apr 2020 16:39:52 +0000
Message-ID: <86066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86066
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only very few people followed the strict policy in the last 5 years. the
maintainers accept backports without reason when it's obvious, so i
updated the policy to reflect that

(cherry picked from commit bcc269e6c87a4f445a7ede5207fe3537b0ce7648)

Backports https://github.com/NixOS/nixpkgs/pull/86026 so it's up to date in the online manual too

Tested build and result looks good.

(I created this backport with my updated backport instructions that are proposed in https://github.com/NixOS/nixpkgs/pull/85727)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86066
base-commit: ba710d964f07a531ee4ba503457d89271d56917e
