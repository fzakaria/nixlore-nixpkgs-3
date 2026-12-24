From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openxcom-extended: 8.7.1 -> 8.7.2
Date: Thu, 24 Dec 2026 01:16:35 +0000
Message-ID: <606727.patch.ff401d2ab9e4@nixpkgs.nixlore.dev>
In-Reply-To: <606727@nixpkgs.nixlore.dev>
References: <606727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606727/commits/ff401d2ab9e4252007c5e73c1747790b0353ebd5
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openxcom-extended/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openxcom-extended/package.nix b/pkgs/by-name/op/openxcom-extended/package.nix
index e799680e3d4b..d548c52b787d 100644
--- a/pkgs/by-name/op/openxcom-extended/package.nix
+++ b/pkgs/by-name/op/openxcom-extended/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openxcom-extended";
-  version = "8.7.1";
+  version = "8.7.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,8 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "MeridianOXC";
     repo = "OpenXcom";
-    rev = "441cae1b071d249d40a223858cb6bd07fd5d791b";
-    hash = "sha256-SGLZGguLzBp4A4RpkpYzvjagNmxPpTzrLWblMwqE9OI=";
+    rev = "b98e252dac417ffed339aa76c0c2211a26bfe962";
+    hash = "sha256-XT6b2elNODaCtcr9KTt7+XuxNgb9WaBgvSO86JU9jQA=";
   };
 
   patches = [
