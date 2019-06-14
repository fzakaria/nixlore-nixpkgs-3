From: "Brian Jones" <brian@uncannyworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/applications/networking/cluster/habitat/default.nix
Date: Fri, 14 Jun 2019 00:31:17 +0000
Message-ID: <63105.patch.0765e308b3ae@nixpkgs.nixlore.dev>
In-Reply-To: <63105@nixpkgs.nixlore.dev>
References: <63105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63105/commits/0765e308b3ae8e7321e07215090da39f4fd1921f
X-GitHub-Login: boj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Pierre <pierreis@users.noreply.github.com>
---
 pkgs/applications/networking/cluster/habitat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
index 53524a3cf618..13d8e670ee10 100644
--- a/pkgs/applications/networking/cluster/habitat/default.nix
+++ b/pkgs/applications/networking/cluster/habitat/default.nix
@@ -36,6 +36,6 @@ buildRustPackage rec {
     homepage = https://www.habitat.sh;
     license = licenses.asl20;
     maintainers = [ maintainers.boj maintainers.rushmorem ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
   };
 }
