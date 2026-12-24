From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-panel: 1.28.7 -> 1.28.8
Date: Thu, 24 Dec 2026 06:55:39 +0000
Message-ID: <606800.patch.961ea9983af6@nixpkgs.nixlore.dev>
In-Reply-To: <606800@nixpkgs.nixlore.dev>
References: <606800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606800/commits/961ea9983af664fb972a0055ec64ef1f9bab1569
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224065539.0U5Tz7iMMZJyR2jtk9mjf1Yv9Novkil0mXegC0wLzrc@z>

---
 pkgs/by-name/ma/mate-panel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mate-panel/package.nix b/pkgs/by-name/ma/mate-panel/package.nix
index bfa6c886474e..9fe929958f9c 100644
--- a/pkgs/by-name/ma/mate-panel/package.nix
+++ b/pkgs/by-name/ma/mate-panel/package.nix
@@ -31,7 +31,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mate-panel";
-  version = "1.28.7";
+  version = "1.28.8";
   outputs = [
     "out"
     "man"
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "mate-panel";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-8GS6JY5kS2YKscItAo8dzudgkZeG51JsSBUj0EfLiZQ=";
+    hash = "sha256-ZakAtXvrlFGx0RDN/jJEknmfiq9/jedM5w+55Ae6V5c=";
   };
 
   strictDeps = true;
