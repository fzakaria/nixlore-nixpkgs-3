From: "Gauthier POGAM--LE MONTAGNER" <Kendos-Kenlen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idea.webstorm: 2016.3.2 -> 2016.3.3
Date: Sun, 19 Feb 2017 02:36:40 +0000
Message-ID: <22985.patch.326fa70896d3@nixpkgs.nixlore.dev>
In-Reply-To: <22985@nixpkgs.nixlore.dev>
References: <22985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22985/commits/326fa70896d3184c628676510654144c5c68ef9b
X-GitHub-Login: GauthierPLM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/idea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
index 12ca97e12c57..2ed8e505d46e 100644
--- a/pkgs/applications/editors/idea/default.nix
+++ b/pkgs/applications/editors/idea/default.nix
@@ -304,12 +304,12 @@ in
 
   webstorm = buildWebStorm rec {
     name = "webstorm-${version}";
-    version = "2016.3.2";
+    version = "2016.3.3";
     description = "Professional IDE for Web and JavaScript development";
     license = stdenv.lib.licenses.unfree;
     src = fetchurl {
       url = "https://download.jetbrains.com/webstorm/WebStorm-${version}.tar.gz";
-      sha256 = "1h3kjvd10j48n9ch2ldqjsizq5n8gkm0vrrvznayc1bz2kjvhavn";
+      sha256 = "08f266afi8ia5jvvgk2lncra2n3i0l5c3h7c8fwxz6y8fhhlas4y";
     };
     wmClass = "jetbrains-webstorm";
   };
