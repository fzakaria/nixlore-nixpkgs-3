From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: Fix typo `fixed-points` to `fixedPoints`
Date: Wed, 11 Jul 2018 21:10:11 +0000
Message-ID: <43387.patch.5b245f5ed532@nixpkgs.nixlore.dev>
In-Reply-To: <43387@nixpkgs.nixlore.dev>
References: <43387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43387/commits/5b245f5ed53231e87e4575de5a6030ada24b734e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 9017319420c8..0621157fef8c 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -202,7 +202,7 @@ rec {
           callPackage = self.newScope {};
           overrideScope = g:
             makeScope newScope
-            (lib.fixed-points.extends f g);
+            (lib.fixedPoints.extends f g);
           packages = f;
         };
     in self;
