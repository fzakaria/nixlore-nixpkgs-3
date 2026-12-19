From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fressnapftracker: 0.3.1 -> 0.4.0
Date: Sat, 19 Dec 2026 07:36:45 +0000
Message-ID: <604558.patch.ca4dcdc8e593@nixpkgs.nixlore.dev>
In-Reply-To: <604558@nixpkgs.nixlore.dev>
References: <604558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604558/commits/ca4dcdc8e59353b4be98234463885f917983e499
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fressnapftracker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fressnapftracker/default.nix b/pkgs/development/python-modules/fressnapftracker/default.nix
index 378a2f005e66..7086d872c857 100644
--- a/pkgs/development/python-modules/fressnapftracker/default.nix
+++ b/pkgs/development/python-modules/fressnapftracker/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fressnapftracker";
-  version = "0.3.1";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eifinger";
     repo = "fressnapftracker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vabHsClyNR4AA5fpbVKR0lWCEgbxl4OTZZSOhXM3Wkk=";
+    hash = "sha256-hvk6+c4ZyL+IaVFOn54bs0UCpFhaQRuCNpgRpyh/Ifs=";
   };
 
   nativeBuildInputs = [
