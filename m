From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throne: 1.4.6 -> 1.4.7
Date: Thu, 17 Dec 2026 13:56:01 +0000
Message-ID: <603778.patch.95052e845bfd@nixpkgs.nixlore.dev>
In-Reply-To: <603778@nixpkgs.nixlore.dev>
References: <603778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603778/commits/95052e845bfddbf843c24b578913a9017189cbdb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throne/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index ff3bce8a1c2a..9874e4e23992 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throne";
-  version = "1.4.6";
+  version = "1.4.7";
 
   src = fetchFromGitHub {
     owner = "throneproj";
     repo = "Throne";
     tag = finalAttrs.version;
-    hash = "sha256-lLGVMRjVBwutjhV21X419ewYOh/RmMlgfOqRrbcitkY=";
+    hash = "sha256-1a/CtwUQacpw2hBVDUfOjriyBY5pucBjHog6QlGGeJQ=";
   };
 
   # NKR_ELEVATION_HINT contains spaces
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     # the main package has no tests, checkPhase would only rebuild all deps without -trimpath
     doCheck = false;
 
-    vendorHash = "sha256-s4GCxdqrkxTrzmh+mbnO0Wwhiu7e5YIa9NEkF8g2HqA=";
+    vendorHash = "sha256-RJ1rw9uXifLjDDnmenEtuSUluPr6ywOWQBXHG/BU43s=";
 
     nativeBuildInputs = [
       protobuf
