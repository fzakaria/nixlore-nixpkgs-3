From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 51.6.0 -> 51.7.0
Date: Wed, 16 Dec 2026 18:49:09 +0000
Message-ID: <603342.patch.d69083bcf469@nixpkgs.nixlore.dev>
In-Reply-To: <603342@nixpkgs.nixlore.dev>
References: <603342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603342/commits/d69083bcf469293e17cefd94ba0aa26d61b8a154
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komikku/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index d0e0b98e7549..482db7b7b871 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -26,14 +26,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "komikku";
-  version = "51.6.0";
+  version = "51.7.0";
   pyproject = false;
 
   src = fetchFromCodeberg {
     owner = "valos";
     repo = "Komikku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+F0pemrT0HMvUaXY6tbPH4Wu5E693qVJfxtyWba4bL4=";
+    hash = "sha256-UwmMx0bFtvWR5b5QoVLlBFErbmCpKAah00H7cjKmS80=";
   };
 
   nativeBuildInputs = [
