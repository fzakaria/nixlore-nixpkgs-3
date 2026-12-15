From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enroll: 1.2.12 -> 1.2.13
Date: Tue, 15 Dec 2026 07:44:40 +0000
Message-ID: <602670.patch.6b529119371f@nixpkgs.nixlore.dev>
In-Reply-To: <602670@nixpkgs.nixlore.dev>
References: <602670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602670/commits/6b529119371f24448982353e3473731d19ea0560
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enroll/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/enroll/package.nix b/pkgs/by-name/en/enroll/package.nix
index ce1c26865411..439a3d55d738 100644
--- a/pkgs/by-name/en/enroll/package.nix
+++ b/pkgs/by-name/en/enroll/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "enroll";
-  version = "1.2.12";
+  version = "1.2.13";
 
   __structuredAttrs = true;
 
@@ -14,9 +14,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cosmic-utils";
     repo = "enroll";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DE0rqZV2YVl67cu+2oC14kk4iYm2y8IYjDgkOQzmJMo=";
+    hash = "sha256-/sTANgHesUJizgjIY7FR4IgwZo+Q9QWfeyvE9pHM+xI=";
   };
-  cargoHash = "sha256-M89+ExOTtJ/BPywll6meNp487IQYkD20iUCze6Hfk9E=";
+  cargoHash = "sha256-8mL+TwyCjn/SjUFO/LdbKr9N61q8UhfppDemw0f7tkk=";
 
   nativeBuildInputs = [ libcosmicAppHook ];
 
