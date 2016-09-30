From: "Periklis Tsirakidis" <periklis.tsirakidis@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] md2man: enable for darwin
Date: Fri, 30 Sep 2016 14:45:46 +0000
Message-ID: <19107.patch.3dc6b1932591@nixpkgs.nixlore.dev>
In-Reply-To: <19107@nixpkgs.nixlore.dev>
References: <19107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19107/commits/3dc6b1932591ae2edb2dc3e1d40fc1d3d683abdb
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/md2man/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/md2man/default.nix b/pkgs/development/tools/misc/md2man/default.nix
index 9e458f2aca5a..208f0ebd411b 100644
--- a/pkgs/development/tools/misc/md2man/default.nix
+++ b/pkgs/development/tools/misc/md2man/default.nix
@@ -20,6 +20,6 @@ buildGoPackage rec {
     license = licenses.mit;
     homepage = https://github.com/cpuguy83/go-md2man;
     maintainers = with maintainers; [offline];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
