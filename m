From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hare-ev: 0.26.0.0 -> 0.26.3.0
Date: Thu, 24 Dec 2026 10:37:34 +0000
Message-ID: <606847.patch.0d2f5b2a2c29@nixpkgs.nixlore.dev>
In-Reply-To: <606847@nixpkgs.nixlore.dev>
References: <606847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606847/commits/0d2f5b2a2c294489a1805bd3b2a7d51c306050fb
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-ev/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-ev/default.nix b/pkgs/development/hare-third-party/hare-ev/default.nix
index 64c149826efd..9e5bb5987184 100644
--- a/pkgs/development/hare-third-party/hare-ev/default.nix
+++ b/pkgs/development/hare-third-party/hare-ev/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare-ev";
-  version = "0.26.0.0";
+  version = "0.26.3.0";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare-ev";
     tag = finalAttrs.version;
-    hash = "sha256-Chetww+F46ZJ+cgVuoFXRVYOT9g13iBK5EembWXQhuc=";
+    hash = "sha256-WJ3d9qasdoV4/Oo5S4UNielE5xu7dW8PRNeqbPE8mLw=";
   };
 
   nativeCheckInputs = [ hareHook ];
