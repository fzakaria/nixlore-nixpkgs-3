From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pango 1.43.0: Fixing wrong sha from #71687
Date: Tue, 29 Oct 2019 13:59:42 +0000
Message-ID: <72253.patch.ee131282f212@nixpkgs.nixlore.dev>
In-Reply-To: <72253@nixpkgs.nixlore.dev>
References: <72253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72253/commits/ee131282f2128f2aa2acefc3fce10afe39a7e9b7
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pango/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 0aa1caf7e64b..9f1e7d5c2fcf 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -45,7 +45,7 @@ in stdenv.mkDerivation rec {
     (fetchpatch {
       # Fixes CVE-2019-1010238
       url = "https://gitlab.gnome.org/GNOME/pango/commit/490f8979a260c16b1df055eab386345da18a2d54.diff";
-      sha256 = "001g3anvwghdrn3yfgi8cp64j0n3l0zwgiphc1izqg7zr76s87fk";
+      sha256 = "1s0qclbaknkx3dkc3n6mlmx3fnhlr2pkncqjkywprpvahmmypr7k";
     })
   ];
 
