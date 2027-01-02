From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth-devel: 1.19.30 -> 1.19.31
Date: Sat, 02 Jan 2027 03:17:37 +0000
Message-ID: <610410.patch.7550bf1d752a@nixpkgs.nixlore.dev>
In-Reply-To: <610410@nixpkgs.nixlore.dev>
References: <610410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610410/commits/7550bf1d752a3992bd4d5250640d5972f84d7467
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wesnoth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
index af511c0bc748..d8e61c5658ee 100644
--- a/pkgs/by-name/we/wesnoth/package.nix
+++ b/pkgs/by-name/we/wesnoth/package.nix
@@ -54,7 +54,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wesnoth${suffix}";
-  version = if enableDevel then "1.19.30" else "1.18.8";
+  version = if enableDevel then "1.19.31" else "1.18.8";
 
   src = fetchFromGitHub {
     owner = "wesnoth";
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash =
       if enableDevel then
-        "sha256-t9BiHlAkjt1wdAudHpDOk+QbKfzzaZLwzbaPTqWQyeo="
+        "sha256-16vTMNIkSBtxOG03/RDTLXGNGu4BnPmKpitMtHikeT4="
       else
         "sha256-Tgp3y120j5nqoBrDo7D9C0FcVO3TH5lf+/SoCjR+ikc=";
   };
