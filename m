From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goverlay: 2.0 -> 2.1.1
Date: Wed, 23 Dec 2026 12:16:52 +0000
Message-ID: <606387.patch.0c28d397f6be@nixpkgs.nixlore.dev>
In-Reply-To: <606387@nixpkgs.nixlore.dev>
References: <606387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606387/commits/0c28d397f6bef52291e1c4dfb1e7961fe6580f04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goverlay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goverlay/package.nix b/pkgs/by-name/go/goverlay/package.nix
index 4a166d7c2547..03425415f197 100644
--- a/pkgs/by-name/go/goverlay/package.nix
+++ b/pkgs/by-name/go/goverlay/package.nix
@@ -33,13 +33,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "goverlay";
-  version = "2.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "benjamimgois";
     repo = "goverlay";
     tag = finalAttrs.version;
-    hash = "sha256-q9vLuiMcyRAdfOkz1CTO6O0ZhhFgyNoY9lkT8QM2JSw=";
+    hash = "sha256-1WRKqDrzXmZCuJZS++AnjYZA/W4FnfTX3zPBXtEHhcY=";
   };
 
   outputs = [
