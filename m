From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vt-cli: 1.3.1 -> 1.4.0
Date: Tue, 22 Dec 2026 09:26:18 +0000
Message-ID: <605930.patch.1f328a3b0756@nixpkgs.nixlore.dev>
In-Reply-To: <605930@nixpkgs.nixlore.dev>
References: <605930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605930/commits/1f328a3b0756aed56a34fa5b6d9610c3286c00c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vt-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vt/vt-cli/package.nix b/pkgs/by-name/vt/vt-cli/package.nix
index fcbcc6d735fb..4ae02d5a2eac 100644
--- a/pkgs/by-name/vt/vt-cli/package.nix
+++ b/pkgs/by-name/vt/vt-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vt-cli";
-  version = "1.3.1";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "vt-cli";
     tag = finalAttrs.version;
-    hash = "sha256-oYdF3UmPT43iXWYx4A3ctDIf96nAriwt0gasOIObhlU=";
+    hash = "sha256-ayurcup+2QS1viLomGcvwVZIDM1PkBssfAMRItalEDo=";
   };
 
-  vendorHash = "sha256-n44nEff0/neaqHfU6UbPjEAW46axJ0hIxrOnlq5QKA0=";
+  vendorHash = "sha256-3YhR4FMdtme7T7H9Q/5h7FU7Yp49aagLA2uAXXMzbLo=";
 
   ldflags = [ "-X github.com/VirusTotal/vt-cli/cmd.Version=${finalAttrs.version}" ];
 
