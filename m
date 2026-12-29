From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluent-gtk-theme: 2025-04-17 -> 2026-12-26
Date: Tue, 29 Dec 2026 09:56:09 +0000
Message-ID: <608864.patch.bf4f0266f3a5@nixpkgs.nixlore.dev>
In-Reply-To: <608864@nixpkgs.nixlore.dev>
References: <608864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608864/commits/bf4f0266f3a5c6d20354665d464d9b7302ade814
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluent-gtk-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-gtk-theme/package.nix b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
index 80eeceb24c3c..c9d2d772b80e 100644
--- a/pkgs/by-name/fl/fluent-gtk-theme/package.nix
+++ b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
@@ -54,13 +54,13 @@ checkAll
   stdenvNoCC.mkDerivation
   (finalAttrs: {
     inherit pname;
-    version = "2025-04-17";
+    version = "2026-12-26";
 
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = "fluent-gtk-theme";
       rev = finalAttrs.version;
-      hash = "sha256-AaFj9lG9lWg0a0ksJ0ufoUpsunR3uDhcdb7oSrvAmPI=";
+      hash = "sha256-XfCBCfdQz7GKhFvBh8Wor8qjm5Olyc1Fa76/YpLePYQ=";
     };
 
     nativeBuildInputs = [
