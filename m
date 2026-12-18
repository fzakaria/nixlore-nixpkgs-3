From: "Yuze Pan" <145409865+yuzeguitarist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck-app: 1.4.7 -> 1.4.8
Date: Fri, 18 Dec 2026 16:13:02 +0000
Message-ID: <604274.patch.a5e6d472c313@nixpkgs.nixlore.dev>
In-Reply-To: <604274@nixpkgs.nixlore.dev>
References: <604274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604274/commits/a5e6d472c3132dcefd0921fdacecefbe5d9a1e3e
X-GitHub-Login: yuzeguitarist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deck-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
index 7f74361a0094..524a73b9c89e 100644
--- a/pkgs/by-name/de/deck-app/package.nix
+++ b/pkgs/by-name/de/deck-app/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "deck-app";
-  version = "1.4.7";
+  version = "1.4.8";
 
   src = fetchurl {
     url = "https://github.com/yuzeguitarist/Deck/releases/download/v${finalAttrs.version}/Deck.dmg";
-    hash = "sha256-qG7ZwRd/oka6jW4py5gvMUS3cFAZBO/Hi7l6wccwYls=";
+    hash = "sha256-WD8kiFPw48lALybw7VJreqF9D2AE33yi7W+SPXm/DLo=";
   };
 
   nativeBuildInputs = [ undmg ];
