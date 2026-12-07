From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] doc/release-notes: mentions the changes in the release notes
Date: Mon, 07 Dec 2026 12:51:07 +0000
Message-ID: <598753.patch.113a0722328c@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/113a0722328c645d29453f1edc7436f349d7a086
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 9638d0ec3e0a..a669175e04ec 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -107,4 +107,4 @@
 
 ### Additions and Improvements {#sec-nixpkgs-release-27.05-lib-additions-improvements}
 
-- Create the first release note entry in this section!
+- tmpfile generatioon backend can now be changed through the option `system.tmpfiles.<name>.enable`. `systemd` and `seedfiles` are included options.
