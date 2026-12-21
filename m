From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arcanist: add fgaz to maintainers
Date: Mon, 21 Dec 2026 15:49:43 +0000
Message-ID: <605591.patch.84d205e3dd21@nixpkgs.nixlore.dev>
In-Reply-To: <605591@nixpkgs.nixlore.dev>
References: <605591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605591/commits/84d205e3dd2101d0b2bbbe7c100e938b9e17b806
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcanist/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
index 0e58cbb73624..3d7f6dd57f8a 100644
--- a/pkgs/by-name/ar/arcanist/package.nix
+++ b/pkgs/by-name/ar/arcanist/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2026.27";
 
   src = fetchgit {
-    url = "https://we.phorgee.it/source/arcanist.git";
+    url = "https://we.phorge.it/source/arcanist.git";
     tag = finalAttrs.version;
     hash = "sha256-6W6JXvWP8r75tLkD2zY/0CqGxoPyVciT5SuGh78BQg8=";
   };
@@ -94,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Command line interface to Phorge and Phabricator";
     homepage = "https://phorge.it/";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.unix;
     mainProgram = "arc";
   };
