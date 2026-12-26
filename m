From: "Johan van Eck" <johman10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flood-for-transmission: 1.0.1 -> 2.1.0
Date: Sat, 26 Dec 2026 09:03:14 +0000
Message-ID: <607556.patch.f430b3037a75@nixpkgs.nixlore.dev>
In-Reply-To: <607556@nixpkgs.nixlore.dev>
References: <607556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607556/commits/f430b3037a753964d1244a8a63d2ca3ce2b6c996
X-GitHub-Login: johman10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/johman10/flood-for-transmission/releases/tag/v2.1.0
Assisted-by: Claude Code (Claude Opus 5.6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index abdfd2976bed..c0b0900b0fc9 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -8,13 +8,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "flood-for-transmission";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "johman10";
     repo = "flood-for-transmission";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OQm9w3XGQ5BfDf+nzUGTe7HkNXsk/5+k3aozZ/OxO3E=";
+    hash = "sha256-DnbGOyrNCQsXa2sFic6wU9E+acWOa+rJWO5dTPemp+E=";
   };
 
   npmDepsHash = "sha256-pAA29TRPRZ5u49q7JqG7VuMIDAxRMVXmQCI2ChRFLxI=";
