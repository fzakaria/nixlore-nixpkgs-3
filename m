From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpunit: 13.5.1 -> 13.5.4
Date: Mon, 21 Dec 2026 12:11:27 +0000
Message-ID: <605484.patch.2842136dd5c7@nixpkgs.nixlore.dev>
In-Reply-To: <605484@nixpkgs.nixlore.dev>
References: <605484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605484/commits/2842136dd5c70e82bbc8257aa26f5f77ccaf95be
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpunit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpunit/package.nix b/pkgs/by-name/ph/phpunit/package.nix
index b1af935c0d1e..67d1d730a986 100644
--- a/pkgs/by-name/ph/phpunit/package.nix
+++ b/pkgs/by-name/ph/phpunit/package.nix
@@ -8,16 +8,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "phpunit";
-  version = "13.5.1";
+  version = "13.5.4";
 
   src = fetchFromGitHub {
     owner = "sebastianbergmann";
     repo = "phpunit";
     tag = finalAttrs.version;
-    hash = "sha256-Ehm8dl76b74kycG2CqhknNpfuv0jvcQs0Nca3B3ehzc=";
+    hash = "sha256-IVAhCY6FRicFWMGPpGQvwihe8pjSa8lLBnKAb9muqmQ=";
   };
 
-  vendorHash = "sha256-QBFP8yYCyDM6fLo1q3/y7+IOy/tYIKSVVF+veOzsQhE=";
+  vendorHash = "sha256-d5El6hojIQiz7Gs5c+JbLrbqNH4CoBsSSUIbvIMRzrk=";
 
   passthru = {
     updateScript = nix-update-script { };
