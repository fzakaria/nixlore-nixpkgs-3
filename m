From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libconfuse: 3.4 -> 3.5
Date: Fri, 01 Jan 2027 14:42:58 +0000
Message-ID: <610174.patch.dd71b365fdc5@nixpkgs.nixlore.dev>
In-Reply-To: <610174@nixpkgs.nixlore.dev>
References: <610174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610174/commits/dd71b365fdc511a0663a797d41bc65e38dcca95f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libconfuse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libconfuse/package.nix b/pkgs/by-name/li/libconfuse/package.nix
index 3466b7a16433..574afbd9be68 100644
--- a/pkgs/by-name/li/libconfuse/package.nix
+++ b/pkgs/by-name/li/libconfuse/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libconfuse";
-  version = "3.4";
+  version = "3.5";
 
   src = fetchFromGitHub {
     owner = "libconfuse";
     repo = "libconfuse";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-sC8O6vcMKvRdRCTXpKl6lgmzFUVG8/LBE7XsGX8F9e4=";
+    hash = "sha256-FAnjEXNPEM3ADshWTjsQ7rWGxjVgVWGoUibwDZDKMP0=";
   };
 
   postPatch = ''
