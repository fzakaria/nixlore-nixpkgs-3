From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliamp: 2.5.0 -> 3.0.2
Date: Sun, 20 Dec 2026 08:03:52 +0000
Message-ID: <604975.patch.e964b3a09d50@nixpkgs.nixlore.dev>
In-Reply-To: <604975@nixpkgs.nixlore.dev>
References: <604975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604975/commits/e964b3a09d5003e4b1eff1d4f843f37318a43ef4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliamp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
index b918801991f1..385a41d086bc 100644
--- a/pkgs/by-name/cl/cliamp/package.nix
+++ b/pkgs/by-name/cl/cliamp/package.nix
@@ -18,16 +18,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cliamp";
-  version = "2.5.0";
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     owner = "bjarneo";
     repo = "cliamp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ESxIsVzJvtgvyHKldb7wlQnfrTnavUT6/oqal4KWCs0=";
+    hash = "sha256-CfeUDKNxYH+qrJ3MvteiwFwwn371AviyahZ9WM969aQ=";
   };
 
-  vendorHash = "sha256-pjIjLm8pnegxk5+FI9zElYKf7AHitSrc4AKMD67kOwQ=";
+  vendorHash = "sha256-I1Yod4wQibzY/czbT8jhATSw3I5jeWIdnwUul1sJBKY=";
 
   ldflags = [
     "-s"
