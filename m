From: "Dmitry Marakasov" <amdmi3@amdmi3.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix schema, maintainers are usually an array
Date: Tue, 04 Apr 2017 15:36:46 +0000
Message-ID: <24628.patch.ef2c8f98ec1c@nixpkgs.nixlore.dev>
In-Reply-To: <24628@nixpkgs.nixlore.dev>
References: <24628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24628/commits/ef2c8f98ec1ce78ca7e128fc9089285eebb115b1
X-GitHub-Login: AMDmi3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/droopy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/droopy/default.nix b/pkgs/applications/networking/droopy/default.nix
index 8be5ee3c775a..93ff39bde64f 100644
--- a/pkgs/applications/networking/droopy/default.nix
+++ b/pkgs/applications/networking/droopy/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     description = "Mini Web server that let others upload files to your computer";
     homepage = http://stackp.online.fr/droopy;
     license = licenses.bsd3;
-    maintainers = maintainers.profpatsch;
+    maintainers = [ maintainers.profpatsch ];
   };
 
 }
