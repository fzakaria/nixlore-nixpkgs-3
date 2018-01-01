From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] mkpasswd: Updates homepage URL.
Date: Mon, 01 Jan 2018 04:12:34 +0000
Message-ID: <33263.patch.3afa6536ea41@nixpkgs.nixlore.dev>
In-Reply-To: <33263@nixpkgs.nixlore.dev>
References: <33263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263/commits/3afa6536ea41b0c4a0d4707f8cd29393f55c3a39
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit automatically fixes the following problem:

> Homepage link "http://packages.qa.debian.org/w/whois.html" is a permanent
> redirect to "https://packages.qa.debian.org/w/whois.html" and should be updated

(Commit automatically made using repology-autofixer)
---
 pkgs/tools/security/mkpasswd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/mkpasswd/default.nix b/pkgs/tools/security/mkpasswd/default.nix
index 88aa71810dcf..b8da305c36d1 100644
--- a/pkgs/tools/security/mkpasswd/default.nix
+++ b/pkgs/tools/security/mkpasswd/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   installPhase = "make install-mkpasswd";
 
   meta = with stdenv.lib; {
-    homepage = http://packages.qa.debian.org/w/whois.html;
+    homepage = https://packages.qa.debian.org/w/whois.html;
     description = "Overfeatured front-end to crypt, from the Debian whois package";
     license = licenses.gpl2;
     maintainers = with maintainers; [ cstrahan fpletz ];
