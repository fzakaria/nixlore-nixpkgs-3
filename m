From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anyrun: 26.10.0 -> 26.12.0
Date: Tue, 29 Dec 2026 11:46:08 +0000
Message-ID: <608897.patch.d8992278a508@nixpkgs.nixlore.dev>
In-Reply-To: <608897@nixpkgs.nixlore.dev>
References: <608897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608897/commits/d8992278a50858c135560febf439e1bfae071ac0
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anyrun-org/anyrun/releases/tag/v26.12.0
Diff: https://github.com/anyrun-org/anyrun/compare/v26.10.0...v26.12.0
---
 pkgs/by-name/an/anyrun/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
index e26db42c62d1..0367f988654f 100644
--- a/pkgs/by-name/an/anyrun/package.nix
+++ b/pkgs/by-name/an/anyrun/package.nix
@@ -18,16 +18,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "anyrun";
-  version = "26.10.0";
+  version = "26.12.0";
 
   src = fetchFromGitHub {
     owner = "anyrun-org";
     repo = "anyrun";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D1keVdbuuX6qM/tH8XRDPGv610oEvPKo9OhaHFluCFQ=";
+    hash = "sha256-Pt/TFj0eJDoFpc8FxAHs9dLl2OeAgr5cCpxJMqR0ro4=";
   };
 
-  cargoHash = "sha256-O37p+CCba7b29QDdXvkUQD2Nt3dsv+sv3waZMHpPMYY=";
+  cargoHash = "sha256-VA+MM2UtmFHvZRxOG04kVBgU/GD/VHbpMs7DLsGBxe8=";
 
   enableParallelBuilding = true;
   doCheck = true;
