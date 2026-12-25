From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: (darwin) 1.2.98.301 -> 1.3.14.3042
Date: Fri, 25 Dec 2026 03:27:42 +0000
Message-ID: <607116.patch.53c4052af481@nixpkgs.nixlore.dev>
In-Reply-To: <607116@nixpkgs.nixlore.dev>
References: <607116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607116/commits/53c4052af48178064277e4ebe09d267888cfb510
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify/darwin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index 232908720a79..9f4445dd37e0 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -11,14 +11,14 @@
 stdenv.mkDerivation {
   inherit pname;
 
-  version = "1.2.98.301";
+  version = "1.3.14.3042";
 
   # WARNING: This Wayback Machine URL redirects to the closest timestamp.
   # Future maintainers must manually check the timestamp exists and exactly matches at:
   # https://web.archive.org/web/*/https://download.scdn.co/SpotifyARM64.dmg
   src = fetchurl {
-    url = "https://web.archive.org/web/20260829115632/https://download.scdn.co/SpotifyARM64.dmg";
-    hash = "sha256-iFLqFQXKPkeCHfzB6hshbZDWjumKN2u4Bj7lvl8waUY=";
+    url = "https://web.archive.org/web/20261222180225/https://download.scdn.co/SpotifyARM64.dmg";
+    hash = "sha256-wQxHrI8XAaA3W2ogIptM2uVkZ9hnR3cau7UyWh0mhPI=";
   };
 
   nativeBuildInputs = [ undmg ];
