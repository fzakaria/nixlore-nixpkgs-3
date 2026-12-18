From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotmatch: 0.2.2 -> 0.8.0
Date: Fri, 18 Dec 2026 21:59:38 +0000
Message-ID: <604422.patch.b49101a1c9d8@nixpkgs.nixlore.dev>
In-Reply-To: <604422@nixpkgs.nixlore.dev>
References: <604422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604422/commits/b49101a1c9d86f03f14d702e1ce33943b352bc6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotmatch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dotmatch/package.nix b/pkgs/by-name/do/dotmatch/package.nix
index 8c290a17a73e..cde51f476793 100644
--- a/pkgs/by-name/do/dotmatch/package.nix
+++ b/pkgs/by-name/do/dotmatch/package.nix
@@ -8,12 +8,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dotmatch";
-  version = "0.2.2";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-xEGqr7aynbUVYNP8aMUqitAe0PCBWKiVRMHZNm8S/Og=";
+    hash = "sha256-fYJavUy3z26AEOxPyczAnG59aMx15/a3VL5NgQ5iHtE=";
   };
 
   build-system = with python3Packages; [
