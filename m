From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jailbreak hjsonschema.
Date: Sat, 18 Apr 2015 16:58:29 +0000
Message-ID: <7448.patch.1415cf8f3257@nixpkgs.nixlore.dev>
In-Reply-To: <7448@nixpkgs.nixlore.dev>
References: <7448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7448/commits/1415cf8f3257876e0b9f506f393af3f4b9a2c87b
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 4385dd9a08f4..65d804a12249 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -62619,6 +62619,7 @@ self: {
        homepage = "https://github.com/seagreen/hjsonschema";
        description = "JSON Schema Draft 4 library";
        license = stdenv.lib.licenses.mit;
+       jailbreak = true;
      }) {};
 
   "hlatex" = callPackage
