From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gollama: 2.0.7 -> 2.0.8
Date: Wed, 16 Dec 2026 11:56:16 +0000
Message-ID: <603163.patch.23c7ff622d2e@nixpkgs.nixlore.dev>
In-Reply-To: <603163@nixpkgs.nixlore.dev>
References: <603163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603163/commits/23c7ff622d2e63b80c9b0a7098ea0b5dc2235b37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gollama/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
index 874ef662b3c8..8d89bf724b97 100644
--- a/pkgs/by-name/go/gollama/package.nix
+++ b/pkgs/by-name/go/gollama/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gollama";
-  version = "2.0.7";
+  version = "2.0.8";
 
   src = fetchFromGitHub {
     owner = "sammcj";
     repo = "gollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NoMWyIS4GMbphF5Pi508B/zOF2gkT/pskAXahZsDwc4=";
+    hash = "sha256-kWBXK8m5jzfXsgRLaNSHgFUVAlsQ4IJwlIJxKjQOziw=";
   };
 
   vendorHash = "sha256-3mrbjz03+1mW44BrER4oBxYJPC50VMuOspR/7jOtI1g=";
