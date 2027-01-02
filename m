From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cozette: 1.30.0 -> 3.0.0
Date: Sat, 02 Jan 2027 00:55:38 +0000
Message-ID: <610384.patch.dc0fa14d6ca3@nixpkgs.nixlore.dev>
In-Reply-To: <610384@nixpkgs.nixlore.dev>
References: <610384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610384/commits/dc0fa14d6ca36e9a7b68f2b9cac8a08b0c999a2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102005538.17Wx9JsGg0LUWCJmkIvfCc8wc19xl9rlQLtW4IIJo1k@z>

---
 pkgs/by-name/co/cozette/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cozette/package.nix b/pkgs/by-name/co/cozette/package.nix
index 07a420b1192d..83a764845a58 100644
--- a/pkgs/by-name/co/cozette/package.nix
+++ b/pkgs/by-name/co/cozette/package.nix
@@ -13,7 +13,7 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "cozette";
-  version = "1.30.0";
+  version = "3.0.0";
 
   outputs = [
     "out"
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
     url = "https://github.com/the-moonwitch/Cozette/releases/download/v.${version}/CozetteFonts-v-${
       builtins.replaceStrings [ "." ] [ "-" ] version
     }.zip";
-    hash = "sha256-Njh6V5wTBKM/1QKmPwG1qiOYyAJSVQXLTBLN03V6DaE=";
+    hash = "sha256-uBeWZALjBJU+4yxDIlENDmQqmhLM9gbOa3h8P6eHsmA=";
   };
 
   nativeBuildInputs = [
