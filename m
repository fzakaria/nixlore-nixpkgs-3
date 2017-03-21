From: "Elmar Athmer" <elmar@athmer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vultr: 1.12.0 -> 1.13.0
Date: Tue, 21 Mar 2017 18:05:38 +0000
Message-ID: <24176.patch.5cfe361079c5@nixpkgs.nixlore.dev>
In-Reply-To: <24176@nixpkgs.nixlore.dev>
References: <24176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24176/commits/5cfe361079c5557afd2fe9a2a13bdd4e219e5b76
X-GitHub-Login: elmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vultr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/vultr/default.nix b/pkgs/development/tools/vultr/default.nix
index fe4b65846511..aac773b11e60 100644
--- a/pkgs/development/tools/vultr/default.nix
+++ b/pkgs/development/tools/vultr/default.nix
@@ -2,14 +2,14 @@
 
 buildGoPackage rec {
   name = "vultr-${version}";
-  version = "1.12.0";
+  version = "1.13.0";
   goPackagePath = "github.com/JamesClonk/vultr";
 
   src = fetchFromGitHub {
     owner = "JamesClonk";
     repo = "vultr";
     rev = "${version}";
-    sha256 = "0fzwzp0vhf3cgl9ij5zpdyn29w9rwwxghr50jjfbagpkfpy4g686";
+    sha256 = "0xjalxl2yncrhbh4m2gyg3cahv3wvq782qd668vim6qks676d9nx";
   };
 
   meta = {
