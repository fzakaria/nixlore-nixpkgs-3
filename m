From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jicofo: 1.0-1205 -> 1.0-1251
Date: Sat, 21 Nov 2026 15:13:33 +0000
Message-ID: <591355.patch.c5d9baf96020@nixpkgs.nixlore.dev>
In-Reply-To: <591355@nixpkgs.nixlore.dev>
References: <591355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591355/commits/c5d9baf960208cae426277385bbb19eaf77f1ad8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jicofo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jicofo/package.nix b/pkgs/by-name/ji/jicofo/package.nix
index 8bc3f350fa54..84ae93d47fce 100644
--- a/pkgs/by-name/ji/jicofo/package.nix
+++ b/pkgs/by-name/ji/jicofo/package.nix
@@ -10,10 +10,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jicofo";
-  version = "1.0-1205";
+  version = "1.0-1251";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jicofo_${finalAttrs.version}-1_all.deb";
-    hash = "sha256-DDfp6j4uPs0StXsDY6QUIaVYYWqbWwcy1KvWEmEWROQ=";
+    hash = "sha256-r4soH1JnnrOvTyi2zC3LySJCFwqdUP1JhN9lZ3IsdVc=";
   };
 
   dontBuild = true;
