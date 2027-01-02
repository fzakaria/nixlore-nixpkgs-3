From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostunnel: 1.11.5 -> 1.12.1
Date: Sat, 02 Jan 2027 05:44:39 +0000
Message-ID: <610444.patch.ce03c81aeb46@nixpkgs.nixlore.dev>
In-Reply-To: <610444@nixpkgs.nixlore.dev>
References: <610444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610444/commits/ce03c81aeb46bae0d0aebcaf9594719acf02b013
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostunnel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index 4ba21d359ce3..2dac46464ae8 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "ghostunnel";
-  version = "1.11.5";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "ghostunnel";
     repo = "ghostunnel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nGnFuTZDCMAx4x0QPptYhv/UTO+opw97HIvaxqgQHPA=";
+    hash = "sha256-b37CIa3ZmddNeDvFMaYYHqWKdM14+d22wckZdMIxTn4=";
   };
 
   vendorHash = null;
