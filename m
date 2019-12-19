From: "Oliver Kopp" <kopp.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix homepage of JabRef
Date: Thu, 19 Dec 2019 20:19:03 +0000
Message-ID: <76062.patch.eb112c8bc37f@nixpkgs.nixlore.dev>
In-Reply-To: <76062@nixpkgs.nixlore.dev>
References: <76062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76062/commits/eb112c8bc37f667c82cd71d47263a68d6cf9b3c2
X-GitHub-Login: koppor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/jabref/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
index b249186c2f17..d0a7757e49d2 100644
--- a/pkgs/applications/office/jabref/default.nix
+++ b/pkgs/applications/office/jabref/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Open source bibliography reference manager";
-    homepage = http://jabref.sourceforge.net;
+    homepage = https://www.jabref.org;
     license = licenses.gpl2;
     platforms = platforms.unix;
     maintainers = [ maintainers.gebner ];
