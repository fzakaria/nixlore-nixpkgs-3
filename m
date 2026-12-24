From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] heaptrack: add maintainer evanwporter
Date: Thu, 24 Dec 2026 03:11:26 +0000
Message-ID: <606759.patch.8394bb684b26@nixpkgs.nixlore.dev>
In-Reply-To: <606759@nixpkgs.nixlore.dev>
References: <606759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606759/commits/8394bb684b26c02354ff69e2f7bf87c37476e53e
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heaptrack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heaptrack/package.nix b/pkgs/by-name/he/heaptrack/package.nix
index 93a8f5b2dc90..4a06fd6dbae3 100644
--- a/pkgs/by-name/he/heaptrack/package.nix
+++ b/pkgs/by-name/he/heaptrack/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/KDE/heaptrack";
     license = lib.licenses.lgpl21Plus;
     mainProgram = "heaptrack_gui";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ evanwporter ];
     platforms = lib.platforms.unix;
   };
 }
