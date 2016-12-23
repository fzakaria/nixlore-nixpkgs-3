From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] os-prober: fix source url
Date: Fri, 23 Dec 2016 22:45:25 +0000
Message-ID: <21385.patch.3655533a93e2@nixpkgs.nixlore.dev>
In-Reply-To: <21385@nixpkgs.nixlore.dev>
References: <21385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21385/commits/3655533a93e27084c6d007a5fa4c9ea7182e432f
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/os-prober/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/os-prober/default.nix b/pkgs/tools/misc/os-prober/default.nix
index cc5e104be42e..583064d58b9e 100644
--- a/pkgs/tools/misc/os-prober/default.nix
+++ b/pkgs/tools/misc/os-prober/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   version = "1.65";
   name = "os-prober-${version}";
   src = fetchurl {
-    url = "mirror://debian/debian/pool/main/o/os-prober_${version}.tar.xz";
+    url = "mirror://debian/pool/main/o/os-prober/os-prober_${version}.tar.xz";
     md5 = "a7e833555f54387a4798ffea8c2bf0d4";
   };
 
