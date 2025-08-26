From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] instaloader: 4.14.2 -> 4.16.2
Date: Tue, 26 Aug 2025 19:35:10 +0000
Message-ID: <437239.patch.b48ae4cf4fbb@nixpkgs.nixlore.dev>
In-Reply-To: <437239@nixpkgs.nixlore.dev>
References: <437239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437239/commits/b48ae4cf4fbb3b4f85df2f18d76ebf6f54db0513
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/instaloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/instaloader/package.nix b/pkgs/by-name/in/instaloader/package.nix
index ae8f3d09d73a..104be8f8ee6a 100644
--- a/pkgs/by-name/in/instaloader/package.nix
+++ b/pkgs/by-name/in/instaloader/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "instaloader";
-  version = "4.14.2";
+  version = "4.16.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "instaloader";
     repo = "instaloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q5/lZ+BHnrod0vG/ZJw/5iJRKKaP3Gbns5yaZH0P2rE=";
+    hash = "sha256-/EeKLO2kRf/SeBVQ2kWtbFJYu4lHsYR328c8wMchOEA=";
   };
 
   build-system = [
