From: "oyren" <m.scheuren@oyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] fix maintainer issue
Date: Mon, 25 Jun 2018 15:31:28 +0000
Message-ID: <42574.patch.9936a44cc33f@nixpkgs.nixlore.dev>
In-Reply-To: <42574@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574/commits/9936a44cc33f293f5bb11d0c8d75423ba6c4e131
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/write_stylus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
index f8728c0b031a..007eafa3e5cb 100644
--- a/pkgs/applications/graphics/write_stylus/default.nix
+++ b/pkgs/applications/graphics/write_stylus/default.nix
@@ -49,6 +49,6 @@ stdenv.mkDerivation rec {
     homepage = http://www.styluslabs.com/;
     description = "Write is a word processor for handwriting.";
     platforms = platforms.linux;
-    maintainers = [ oyren ];
+    maintainers = with maintainers; [ oyren ];
   };
 }
