From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwsafe: 1.25.0 -> 1.27.0pre
Date: Mon, 12 Oct 2026 21:02:41 +0000
Message-ID: <573371.patch.1f52c0addef9@nixpkgs.nixlore.dev>
In-Reply-To: <573371@nixpkgs.nixlore.dev>
References: <573371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573371/commits/1f52c0addef9d02dd8d0e50e684e12a812e3c596
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwsafe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pw/pwsafe/package.nix b/pkgs/by-name/pw/pwsafe/package.nix
index ba5db44ac7f1..e48e4064e556 100644
--- a/pkgs/by-name/pw/pwsafe/package.nix
+++ b/pkgs/by-name/pw/pwsafe/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pwsafe";
-  version = "1.25.0"; # do NOT update to 3.x Windows releases
+  version = "1.27.0pre"; # do NOT update to 3.x Windows releases
 
   src = fetchFromGitHub {
     owner = "pwsafe";
     repo = "pwsafe";
     rev = finalAttrs.version;
-    hash = "sha256-ebwrGgZIzWux5lvYeRiBRutZtMqXwDpolsNNoE4jHrk=";
+    hash = "sha256-X6z6H4XqLUSq/zEqC+OHdjBQa5aQ8dfLXFTaOwDD3WM=";
   };
 
   strictDeps = true;
