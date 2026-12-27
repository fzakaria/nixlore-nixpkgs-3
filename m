From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whodap: 0.2.1 -> 0.2.2
Date: Sun, 27 Dec 2026 03:35:48 +0000
Message-ID: <607879.patch.2d617fdc0e17@nixpkgs.nixlore.dev>
In-Reply-To: <607879@nixpkgs.nixlore.dev>
References: <607879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607879/commits/2d617fdc0e179b3a3296be98ef67c0964308acec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whodap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whodap/default.nix b/pkgs/development/python-modules/whodap/default.nix
index a4cc6b64a799..2cf8b14d90b0 100644
--- a/pkgs/development/python-modules/whodap/default.nix
+++ b/pkgs/development/python-modules/whodap/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "whodap";
-  version = "0.2.1";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pogzyb";
     repo = "whodap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p9a8UJnq1ZqsHRUb46nTq+QLJy8+gOWdM496rZzdn9s=";
+    hash = "sha256-KMADqFoOFaKOJ3y4vzE0U4HIgzvViZBXwrpThi844Tc=";
   };
 
   postPatch = ''
