From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] anomaly-hex: 3.8.1 -> 3.9.1
Date: Tue, 01 Dec 2026 06:37:41 +0000
Message-ID: <595970.patch.f32d666dccb9@nixpkgs.nixlore.dev>
In-Reply-To: <595970@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970/commits/f32d666dccb98a421e0ceefcffefcf866eeeffe5
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anomaly-hex/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anomaly-hex/package.nix b/pkgs/by-name/an/anomaly-hex/package.nix
index b1360d3c3f20..f7cd33db3ad1 100644
--- a/pkgs/by-name/an/anomaly-hex/package.nix
+++ b/pkgs/by-name/an/anomaly-hex/package.nix
@@ -42,7 +42,7 @@
 
 let
   pname = "anomaly-hex";
-  version = "3.8.1";
+  version = "3.9.1";
 
   alsaPlugins = symlinkJoin {
     name = "anomaly-hex-alsa-plugins";
@@ -89,7 +89,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/anomalyco/hex/releases/download/v${version}/hex-${version}-macos-arm64.zip";
-      hash = "sha256-3GBGh51pBTsXZqPk3WfqqFcmEEspTq5u+CvpVVdApkg=";
+      hash = "sha256-X/EhwUOHENhYMJBMzwxxALYHrL3KBychZuYjX/JQ4nc=";
     };
 
     nativeBuildInputs = [
@@ -131,10 +131,10 @@ let
       owner = "anomalyco";
       repo = "hex";
       tag = "v${version}";
-      hash = "sha256-Je5OBRafjyVQspQtQP07CatAWJEPwJsgupR/o8SeZ/E=";
+      hash = "sha256-/ft91arVLUUlNCcN6pXO+CSjQE9Va6NkVre3MqVfjww=";
     };
 
-    cargoHash = "sha256-sMtaDNGq5kEUtsKZSlqCfR7hfd4nfEXSWCAnWHmTtb0=";
+    cargoHash = "sha256-G86V+27QEFF0TYk8Lh0DcH95N8fd8hueXxyzYeWppRI=";
 
     nativeBuildInputs = [
       pkg-config
