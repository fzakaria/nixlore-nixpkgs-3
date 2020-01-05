From: "Ryan Orendorff" <12442942+ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] cubical agda: add alexarice as maintainer
Date: Sun, 05 Jan 2020 19:13:36 +0000
Message-ID: <76994.patch.7cd698f9fa80@nixpkgs.nixlore.dev>
In-Reply-To: <76994@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994/commits/7cd698f9fa80032b27b15caaf953412b6fc5870e
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/agda/cubical/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index affbf600bc89..5d727983db98 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -28,6 +28,6 @@ mkDerivation rec {
       "A cubical type theory library for use with the Agda compiler";
     license = licenses.mit;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ ryanorendorff ];
+    maintainers = with maintainers; [ alexarice ryanorendorff ];
   };
 }
