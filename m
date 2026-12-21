From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tagref: 1.14.0 -> 1.14.1
Date: Mon, 21 Dec 2026 10:11:10 +0000
Message-ID: <605410.patch.51ce03e2ec2a@nixpkgs.nixlore.dev>
In-Reply-To: <605410@nixpkgs.nixlore.dev>
References: <605410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605410/commits/51ce03e2ec2a0a04eac59cd68d03320d82278ffd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tagref/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tagref/package.nix b/pkgs/by-name/ta/tagref/package.nix
index 256f960c5a9d..aa0b299e529d 100644
--- a/pkgs/by-name/ta/tagref/package.nix
+++ b/pkgs/by-name/ta/tagref/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tagref";
-  version = "1.14.0";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "stepchowfun";
     repo = "tagref";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-vM7c9SPAiLn1WMHXBuXznhzd7dGVG28IxtvQtA0bOpg=";
+    sha256 = "sha256-gqeip+dILJZJ7oqKdLl1GvdfCKoHBPUH5gCPT4PyPTo=";
   };
 
-  cargoHash = "sha256-RqFMem/dC7kSmW84YuZ4oOqbOT3616/nworaMdTD/m0=";
+  cargoHash = "sha256-k6JTe34ggEla2RMt1tRF3KPmasD6bXTMi9RM6qjArJg=";
 
   meta = {
     description = "Manage cross-references in your code";
