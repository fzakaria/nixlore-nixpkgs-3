From: "Ben Justus Bals" <benbals@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jabref: 3.8.1 -> 4.3.1
Date: Fri, 01 Nov 2019 14:03:48 +0000
Message-ID: <72423.patch.3a9408b6a08c@nixpkgs.nixlore.dev>
In-Reply-To: <72423@nixpkgs.nixlore.dev>
References: <72423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72423/commits/3a9408b6a08cfa8a18c92e0156dd05bd6a8a7cef
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/jabref/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
index b249186c2f17..00927f38b887 100644
--- a/pkgs/applications/office/jabref/default.nix
+++ b/pkgs/applications/office/jabref/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, makeWrapper, makeDesktopItem, jdk, jre, wrapGAppsHook, gtk3, gsettings-desktop-schemas }:
 
 stdenv.mkDerivation rec {
-  version = "3.8.1";
+  version = "4.3.1";
   pname = "jabref";
 
   src = fetchurl {
     url = "https://github.com/JabRef/jabref/releases/download/v${version}/JabRef-${version}.jar";
-    sha256 = "11asfym74zdq46i217z5n6vc79gylcx8xn7nvwacfqmym0bz79cg";
+    sha256 = "15f3risav4vlr3jvmrn93qfw54filfxl99h6j3cmj2j3kh3ywljv";
   };
 
   desktopItem = makeDesktopItem {
