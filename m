From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] doc: add entry about explicit `runHook` into release notes
Date: Tue, 20 Oct 2026 10:27:33 +0000
Message-ID: <576327.patch.6d3ceece71cd@nixpkgs.nixlore.dev>
In-Reply-To: <576327@nixpkgs.nixlore.dev>
References: <576327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576327/commits/6d3ceece71cd07b98cbe806ae7c83c13e4d99394
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 1eabfb3a1804..e08846b7f7e4 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -2,9 +2,7 @@
 
 ## Highlights {#sec-release-27.05-highlights}
 
-<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
-
-- Create the first release note entry in this section!
+- Standard builder now takes care of phase hooks, previously recommended explicit calls to `runHook` (e.g. `runHook preInstall` when overridding `installPhase`) are now deprecated [#576327](https://github.com/NixOS/nixpkgs/pull/576327)
 
 ## New Modules {#sec-release-27.05-new-modules}
 
