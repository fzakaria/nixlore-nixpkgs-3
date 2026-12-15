From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unftp: 0.17.0 -> 0.18.0
Date: Tue, 15 Dec 2026 22:23:13 +0000
Message-ID: <602977.patch.f1ea054ed7ab@nixpkgs.nixlore.dev>
In-Reply-To: <602977@nixpkgs.nixlore.dev>
References: <602977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602977/commits/f1ea054ed7ab55ae9bc6ee69a46967b4bfad1080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unftp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unftp/package.nix b/pkgs/by-name/un/unftp/package.nix
index e1c705b7f64a..c0422734daf8 100644
--- a/pkgs/by-name/un/unftp/package.nix
+++ b/pkgs/by-name/un/unftp/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "unftp";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "Cloudinvoke";
     repo = "unftp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rlgpHPhBrHQW4fo+QLxG/0Z50KSHQmYAEGpCcqJ1mGk=";
+    hash = "sha256-R0gX6OxZQAcp6m1w3JcGozyXWLgqXCbjGWq++rPmut0=";
   };
 
-  cargoHash = "sha256-54vz348nuyufocDIh+HlkYTub1Wq0ICF+iE1+YnULCI=";
+  cargoHash = "sha256-fbef3q1Q5AnqlXXJCGMyAxzuhh+KubuWqqhuCIIkgkg=";
 
   nativeBuildInputs = [ pkg-config ];
 
