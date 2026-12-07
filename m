From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/77] doc/release-notes: mentions the changes in the release notes
Date: Mon, 07 Dec 2026 12:52:18 +0000
Message-ID: <598753.patch.3fa8170e96f3@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/3fa8170e96f304336b3bf61e6963041c4894171a
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..9d2dc2b7d530 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -99,4 +99,4 @@
 
 ### Additions and Improvements {#sec-nixpkgs-release-27.05-lib-additions-improvements}
 
-- Create the first release note entry in this section!
+- tmpfile generatioon backend can now be changed through the option `system.tmpfiles.<name>.enable`. `systemd` and `seedfiles` are included options.
