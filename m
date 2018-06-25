From: "oyren" <m.scheuren@oyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] license added
Date: Mon, 25 Jun 2018 15:31:31 +0000
Message-ID: <42574.patch.8fa0c3444a68@nixpkgs.nixlore.dev>
In-Reply-To: <42574@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574/commits/8fa0c3444a688dde15dcb09c0ec5f73060a5565b
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/write_stylus/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
index 9eacfc6d3086..57400ce99fbd 100644
--- a/pkgs/applications/graphics/write_stylus/default.nix
+++ b/pkgs/applications/graphics/write_stylus/default.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
     homepage = http://www.styluslabs.com/;
     description = "Write is a word processor for handwriting.";
     platforms = platforms.linux;
+    license = stdenv.lib.licenses.unfree;
     maintainers = with maintainers; [ oyren ];
   };
 }
