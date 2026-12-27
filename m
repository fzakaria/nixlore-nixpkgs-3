From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] libtatsu: 1.1.1 -> 1.2.0
Date: Sun, 27 Dec 2026 00:45:09 +0000
Message-ID: <607833.patch.37aecb2fbdb5@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/37aecb2fbdb565db289ce9ea4e3495859a0fccb6
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtatsu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtatsu/package.nix b/pkgs/by-name/li/libtatsu/package.nix
index d296a5e457e3..6e505e19c111 100644
--- a/pkgs/by-name/li/libtatsu/package.nix
+++ b/pkgs/by-name/li/libtatsu/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtatsu";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "libtatsu";
     tag = finalAttrs.version;
-    hash = "sha256-DdYJhT/Fwhf3QRIEnYMMUSui5JtqKDAIf5mZ9kxjLME=";
+    hash = "sha256-0+f6oIrMY/q5oWTMiUEayEO8f0UsyzpJ+yJoSydwvcg=";
   };
 
   preAutoreconf = ''
