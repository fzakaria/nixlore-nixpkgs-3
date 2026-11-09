From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/README.md: add nixpkgs-ctl to unofficial maintainer tooling
Date: Mon, 09 Nov 2026 01:52:39 +0000
Message-ID: <585218.patch.7744f9f8206d@nixpkgs.nixlore.dev>
In-Reply-To: <585218@nixpkgs.nixlore.dev>
References: <585218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585218/commits/7744f9f8206def7e3f6e99be9e109ef4cceaaff7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 maintainers/README.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/maintainers/README.md b/maintainers/README.md
index 240879effd6a..901ac288a5e7 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -73,6 +73,9 @@ Example: [repology.org/maintainer/pbsds](https://repology.org/maintainer/pbsds%4
 
 [nixpk.gs/pr-tracker](https://nixpk.gs/pr-tracker.html) and [nixpkgs-tracker.ocfox.me](https://nixpkgs-tracker.ocfox.me/) can visualize the release status of any nixpkgs pull request.
 
+[nixpkgs-ctl.kamadorueda.com](https://nixpkgs-ctl.kamadorueda.com/) lists the open update pull requests of the packages you maintain, your review requests, and the pull requests you can merge with the nixpkgs-merge-bot (or the rule that blocks it).
+It also lists packages without a maintainer.
+
 ## Reviewing contributions
 
 ### Individual maintainer list
