From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: 21.2.1 -> 21.2.2
Date: Sat, 19 Dec 2026 10:09:56 +0000
Message-ID: <604594.patch.c6bd4e8fd8b7@nixpkgs.nixlore.dev>
In-Reply-To: <604594@nixpkgs.nixlore.dev>
References: <604594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604594/commits/c6bd4e8fd8b726fab0b88ac939df61a82499a5c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davinci-resolve/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index dc1d48debd2e..a944360353a5 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -56,7 +56,7 @@ let
   davinci = (
     stdenv.mkDerivation rec {
       pname = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
-      version = "21.2.1";
+      version = "21.2.2";
 
       nativeBuildInputs = [
         appimageTools.appimage-exec
@@ -78,9 +78,9 @@ let
             outputHashAlgo = "sha256";
             outputHash =
               if studioVariant then
-                "sha256-/6CFl4cybpEnJ6sCkXOZsmEXn3ccJRQZDD7O6iBo44I="
+                "sha256-I/xiICXWL12mzNDTLFCUkwl9hVTLXbA3VUfbSBt5uec="
               else
-                "sha256-sIL8Mb2Yemggn48zX92YbUsm1McwVWfdXK9tSgoJ5Ec=";
+                "sha256-FABP4dPD/gkK7KvAWOGuy6ZqtFPDfv/piZE1YgeT8/w=";
 
             impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
