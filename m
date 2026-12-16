From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.25.910 -> 2.25.911
Date: Wed, 16 Dec 2026 08:26:49 +0000
Message-ID: <603103.patch.f47a4c612c01@nixpkgs.nixlore.dev>
In-Reply-To: <603103@nixpkgs.nixlore.dev>
References: <603103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603103/commits/f47a4c612c01e62348ff7cc512e8f5ffe4d7edeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urllib3-future/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 507dcc942504..9172aa86b61d 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
-  version = "2.25.910";
+  version = "2.25.911";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = finalAttrs.version;
-    hash = "sha256-VBrnwXnvC2aEjF/m0UAm0oLapP+q3YN1CC32lo5FiF8=";
+    hash = "sha256-1kDSy9dPSI0BO+DwGlgyXJ5B6x6Ogpok5RuMCZU+J/o=";
   };
 
   postPatch = ''
