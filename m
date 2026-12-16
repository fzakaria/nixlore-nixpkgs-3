From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroncal: 0.17.6 -> 0.17.8
Date: Wed, 16 Dec 2026 03:20:55 +0000
Message-ID: <603041.patch.f8278bf10df8@nixpkgs.nixlore.dev>
In-Reply-To: <603041@nixpkgs.nixlore.dev>
References: <603041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603041/commits/f8278bf10df8f96bd0d01b4669d57155eeaa7a77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroncal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chroncal/package.nix b/pkgs/by-name/ch/chroncal/package.nix
index 0cf150cd4996..2cb1d0e236d5 100644
--- a/pkgs/by-name/ch/chroncal/package.nix
+++ b/pkgs/by-name/ch/chroncal/package.nix
@@ -9,17 +9,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "chroncal";
-  version = "0.17.6";
+  version = "0.17.8";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DouglasdeMoura";
     repo = "chroncal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tgf1YJCSU85j0C1wffhXGj9tdahHphUo/IOM9uJ0JBs=";
+    hash = "sha256-8YRBuWeF5O6QUxKfYXppXMYLSwPkKUmMoaoB35Qzomk=";
   };
 
-  vendorHash = "sha256-beevomokheCfqU4uyErIrHbzZfZbVSEsxe4XTJFA7IQ=";
+  vendorHash = "sha256-y7/ZKax9Uqj+/RR46nTTZD+nODysezysfPRFAI6gfGI=";
 
   nativeBuildInputs = [
     writableTmpDirAsHomeHook # multiple tests need a writable $HOME for the database
