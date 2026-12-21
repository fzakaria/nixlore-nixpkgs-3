From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.e2b: 2.67.1 -> 2.68.0
Date: Mon, 21 Dec 2026 15:59:05 +0000
Message-ID: <605593.patch.32def8b5f52c@nixpkgs.nixlore.dev>
In-Reply-To: <605593@nixpkgs.nixlore.dev>
References: <605593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605593/commits/32def8b5f52ce7e96a3f6baaf8593dadeaffc20e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/e2b/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/e2b/default.nix b/pkgs/development/python-modules/e2b/default.nix
index b33e1782621c..9467ad5ea92a 100644
--- a/pkgs/development/python-modules/e2b/default.nix
+++ b/pkgs/development/python-modules/e2b/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "e2b";
-  version = "2.67.1";
+  version = "2.68.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "e2b-dev";
     repo = "E2B";
     tag = "@e2b/python-sdk@${finalAttrs.version}";
-    hash = "sha256-wMi3Jh40m9E8lj9HZeVZtB+RP8JJLaXzgXYYtTlJysA=";
+    hash = "sha256-2TmSckOxnRMPPZWGKmhSC7VSrpAMh9zRnQsZGIrhl7w=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python-sdk";
