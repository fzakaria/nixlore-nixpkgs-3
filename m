From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davmail: 4.7.1 -> 4.7.2
Date: Mon, 18 Apr 2016 09:25:28 +0000
Message-ID: <14797.patch.b5afd5ae0b51@nixpkgs.nixlore.dev>
In-Reply-To: <14797@nixpkgs.nixlore.dev>
References: <14797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14797/commits/b5afd5ae0b51665c8f9a485aa9f84332b7f7af37
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/davmail/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/davmail/default.nix b/pkgs/applications/networking/davmail/default.nix
index 5fc770624c21..062dbf794b00 100644
--- a/pkgs/applications/networking/davmail/default.nix
+++ b/pkgs/applications/networking/davmail/default.nix
@@ -1,10 +1,10 @@
 { fetchurl, stdenv, jre, glib, libXtst, gtk, makeWrapper }:
 
 stdenv.mkDerivation rec {
-  name = "davmail-4.7.1";
+  name = "davmail-4.7.2";
   src = fetchurl {
-    url = "mirror://sourceforge/davmail/4.7.1/davmail-linux-x86_64-4.7.1-2416.tgz";
-    sha256 = "c3bf1a3a94f35586a3a8d2d28cdaf8c9514a8cf904a51fd74961e93909c9d2a4";
+    url = "mirror://sourceforge/davmail/4.7.2/davmail-linux-x86_64-4.7.2-2427.tgz";
+    sha256 = "0hanv90klhbsxcizz8xddd4zn1j59bs43j4qllg04r2b1cbpkgh2";
   };
 
   buildInputs = [ makeWrapper ];
