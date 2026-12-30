From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.letpot: 0.7.0 -> 0.7.2
Date: Wed, 30 Dec 2026 19:59:34 +0000
Message-ID: <609557.patch.f7f6db7d9237@nixpkgs.nixlore.dev>
In-Reply-To: <609557@nixpkgs.nixlore.dev>
References: <609557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609557/commits/f7f6db7d9237704a9ccce0613966190ea2456e82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/letpot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/letpot/default.nix b/pkgs/development/python-modules/letpot/default.nix
index 18d8f6778fdc..031137a035d3 100644
--- a/pkgs/development/python-modules/letpot/default.nix
+++ b/pkgs/development/python-modules/letpot/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "letpot";
-  version = "0.7.0";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpelgrom";
     repo = "python-letpot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w4WS0AyNd4dNtA/fBKieDW2YXwBFltRkJvaGemRjsv4=";
+    hash = "sha256-aHU97f61F3wkT6O4oJhMi5VajiSP2WO0hxrR8lgDRx8=";
   };
 
   nativeBuildInputs = [
