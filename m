From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mammoth: 1.13.0 -> 1.13.1
Date: Mon, 14 Dec 2026 14:56:07 +0000
Message-ID: <602348.patch.1a1f4d087d11@nixpkgs.nixlore.dev>
In-Reply-To: <602348@nixpkgs.nixlore.dev>
References: <602348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602348/commits/1a1f4d087d1103036bdf3edee1d037116366c4ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mammoth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mammoth/default.nix b/pkgs/development/python-modules/mammoth/default.nix
index 98d709417f49..034b7ca31744 100644
--- a/pkgs/development/python-modules/mammoth/default.nix
+++ b/pkgs/development/python-modules/mammoth/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mammoth";
-  version = "1.13.0";
+  version = "1.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mwilliamson";
     repo = "python-mammoth";
     tag = finalAttrs.version;
-    hash = "sha256-F8lgtxlvM44qvHTv5wK6CKGepV6Jh+SWUoWEzdnLkEI=";
+    hash = "sha256-a0L8ZOYoriqdmXDbTTTioLKMJMxOxBKFcqy9g5iJ6RM=";
   };
 
   postPatch = ''
