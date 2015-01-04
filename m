From: "dev.hell" <devhell@mailfresser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libstrophe: Fix typo
Date: Sun, 04 Jan 2015 21:41:50 +0000
Message-ID: <5582.patch.b89b6d1599bd@nixpkgs.nixlore.dev>
In-Reply-To: <5582@nixpkgs.nixlore.dev>
References: <5582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5582/commits/b89b6d1599bd509656246a30d451b6ff49d33693
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libstrophe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libstrophe/default.nix b/pkgs/development/libraries/libstrophe/default.nix
index 1df9342610b9..548ff7ac403d 100644
--- a/pkgs/development/libraries/libstrophe/default.nix
+++ b/pkgs/development/libraries/libstrophe/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
       minimal dependencies and is configurable for various environments. It
       runs well on both Linux, Unix, and Windows based platforms.
     '';
-    hompeage = http://strophe.im/libstrophe/;
+    homepage = http://strophe.im/libstrophe/;
     license = stdenv.lib.licenses.gpl3;
     maintainers = [ stdenv.lib.maintainers.devhell ];
   };
