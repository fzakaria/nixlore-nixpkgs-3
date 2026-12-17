From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.x-wr-timezone: 2.0.1 -> 3.0.0
Date: Thu, 17 Dec 2026 04:30:59 +0000
Message-ID: <603505.patch.df26ba20005a@nixpkgs.nixlore.dev>
In-Reply-To: <603505@nixpkgs.nixlore.dev>
References: <603505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603505/commits/df26ba20005abaef2ce34bf3013947eb3cf39327
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/x-wr-timezone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/x-wr-timezone/default.nix b/pkgs/development/python-modules/x-wr-timezone/default.nix
index a29bf1559d4f..e644ecdfd7c3 100644
--- a/pkgs/development/python-modules/x-wr-timezone/default.nix
+++ b/pkgs/development/python-modules/x-wr-timezone/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "x-wr-timezone";
-  version = "2.0.1";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCalendar";
     repo = "x-wr-timezone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Llpe3Z0Yfd0vRgx95D4YVrnNJk0g/VqPuNvtUrUpFk0=";
+    hash = "sha256-Pm3ePp0H1i+SqqwP/tPneMIrqEM9Ef9pyYI12ho7En8=";
   };
 
   build-system = [ setuptools ];
