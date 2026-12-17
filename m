From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sofka: add homepage url
Date: Thu, 17 Dec 2026 12:51:14 +0000
Message-ID: <603758.patch.cad227be373b@nixpkgs.nixlore.dev>
In-Reply-To: <603758@nixpkgs.nixlore.dev>
References: <603758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603758/commits/cad227be373b2428f49c9b29037d4774fe1ae282
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sofka/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sofka/package.nix b/pkgs/by-name/so/sofka/package.nix
index 0fa72d4213aa..f2961c73e686 100644
--- a/pkgs/by-name/so/sofka/package.nix
+++ b/pkgs/by-name/so/sofka/package.nix
@@ -57,7 +57,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Kubernetes TUI, reimagined in Rust";
-    homepage = "https://github.com/nklmilojevic/sofka";
+    homepage = "https://sofka.rs/";
+    downloadPage = "https://github.com/nklmilojevic/sofka";
     changelog = "https://github.com/nklmilojevic/sofka/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license =
       with lib.licenses;
