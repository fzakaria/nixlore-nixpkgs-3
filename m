From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] sheepdog: Fix more missing semicolons
Date: Mon, 02 Oct 2017 16:34:16 +0000
Message-ID: <30025.patch.85a178b04795@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/85a178b047951ccb6269dcbaf8cf3f4df1e7bf85
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sheepdog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/sheepdog/default.nix b/pkgs/tools/filesystems/sheepdog/default.nix
index 47bc14ddf2cf..d67795896ee8 100644
--- a/pkgs/tools/filesystems/sheepdog/default.nix
+++ b/pkgs/tools/filesystems/sheepdog/default.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation rec {
       cloning, and thin provisioning.
       '';
 
-    homepage = https://sheepdog.github.io/sheepdog/
-    license = https://raw.githubusercontent.com/sheepdog/sheepdog/master/COPYING
+    homepage = https://sheepdog.github.io/sheepdog/;
+    license = https://raw.githubusercontent.com/sheepdog/sheepdog/master/COPYING;
     platforms = stdenv.lib.platforms.linux;
   };
 }
