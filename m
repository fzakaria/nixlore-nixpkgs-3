From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes: 26.12.10 -> 27.1.0
Date: Sat, 02 Jan 2027 06:50:23 +0000
Message-ID: <610456.patch.4c7bab914c93@nixpkgs.nixlore.dev>
In-Reply-To: <610456@nixpkgs.nixlore.dev>
References: <610456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610456/commits/4c7bab914c93825356c32a8a247448f6563979cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qownnotes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qo/qownnotes/package.nix b/pkgs/by-name/qo/qownnotes/package.nix
index bde01d8ad11e..ac894c055258 100644
--- a/pkgs/by-name/qo/qownnotes/package.nix
+++ b/pkgs/by-name/qo/qownnotes/package.nix
@@ -19,11 +19,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "qownnotes";
   appname = "QOwnNotes";
-  version = "26.12.10";
+  version = "27.1.0";
 
   src = fetchurl {
     url = "https://github.com/pbek/QOwnNotes/releases/download/v${finalAttrs.version}/qownnotes-${finalAttrs.version}.tar.xz";
-    hash = "sha256-eDBStaQYHkxVoLyxvWrsjASMbTRqDrRo9mHy7Dlpuds=";
+    hash = "sha256-9kyTnkrAmsl1jm99ny6+ObvCXgn3bc4DqRUYdoPaZr8=";
   };
 
   nativeBuildInputs = [
