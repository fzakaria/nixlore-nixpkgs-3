From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wego: 2.4 -> 3.0
Date: Mon, 21 Dec 2026 03:36:00 +0000
Message-ID: <605328.patch.ce1c5c48bb14@nixpkgs.nixlore.dev>
In-Reply-To: <605328@nixpkgs.nixlore.dev>
References: <605328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605328/commits/ce1c5c48bb1447b4bf52d3c37b4ed4322a8b27c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wego/package.nix b/pkgs/by-name/we/wego/package.nix
index 934e1ad8a152..286edb1c20c2 100644
--- a/pkgs/by-name/we/wego/package.nix
+++ b/pkgs/by-name/we/wego/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "wego";
-  version = "2.4";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "schachmat";
     repo = "wego";
     rev = finalAttrs.version;
-    sha256 = "sha256-RKVVOgM6eEWTHYb++AVTTjPLm/4R9SHFly4boRw9Ktw=";
+    sha256 = "sha256-izNfqO/S+Kk0q5ZpM/APVaq6+AvdGad9WFVWJlkgNH4=";
   };
 
-  vendorHash = "sha256-PSl0bGzyG9XBZPi8+YzLNq3JEm7QtmfX0272xOgtbek=";
+  vendorHash = "sha256-5+CmThFRLRWSc6kJEY/eiQ6LwL7LM6BLTvaIBnLXxjY=";
 
   meta = {
     homepage = "https://github.com/schachmat/wego";
