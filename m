From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohue: 4.9.3 -> 4.9.5
Date: Sat, 26 Dec 2026 15:53:34 +0000
Message-ID: <607685.patch.f21bee3166d6@nixpkgs.nixlore.dev>
In-Reply-To: <607685@nixpkgs.nixlore.dev>
References: <607685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607685/commits/f21bee3166d6d9dbf369c59b9409fe5fc1aee6af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohue/default.nix b/pkgs/development/python-modules/aiohue/default.nix
index b84aea1acf6c..468ccffd62e9 100644
--- a/pkgs/development/python-modules/aiohue/default.nix
+++ b/pkgs/development/python-modules/aiohue/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohue";
-  version = "4.9.3";
+  version = "4.9.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiohue";
     tag = finalAttrs.version;
-    hash = "sha256-sNWNs6tqNrVlojPt8YtMDYRMuh5td0D7Co1zEAKnLAQ=";
+    hash = "sha256-GFxSCJNdRJcazkTpS2GtyckDMyRtXNGAXF27IK5mpS0=";
   };
 
   postPatch = ''
