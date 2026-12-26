From: "Johan van Eck" <johman10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flood-for-transmission: 2.1.0 -> 2.2.1
Date: Sat, 26 Dec 2026 09:03:15 +0000
Message-ID: <607556.patch.e26126640e25@nixpkgs.nixlore.dev>
In-Reply-To: <607556@nixpkgs.nixlore.dev>
References: <607556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607556/commits/e26126640e2548c1be3328c19a4e27db4d4df8bb
X-GitHub-Login: johman10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/johman10/flood-for-transmission/releases/tag/v2.2.1
---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index c0b0900b0fc9..eb477370ddc6 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -8,13 +8,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "flood-for-transmission";
-  version = "2.1.0";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "johman10";
     repo = "flood-for-transmission";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DnbGOyrNCQsXa2sFic6wU9E+acWOa+rJWO5dTPemp+E=";
+    hash = "sha256-aECQUWptqX+usExBobjY68heAIhHUrFbGaKWnDOIEpI=";
   };
 
   npmDepsHash = "sha256-pAA29TRPRZ5u49q7JqG7VuMIDAxRMVXmQCI2ChRFLxI=";
