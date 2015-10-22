From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gplaycli: fix license
Date: Thu, 22 Oct 2015 08:17:17 +0000
Message-ID: <10529.patch.93a06285df75@nixpkgs.nixlore.dev>
In-Reply-To: <10529@nixpkgs.nixlore.dev>
References: <10529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10529/commits/93a06285df75826aa0e29d37389306cefbd06839
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 200a26f6b64a..6a6b2ac21545 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3834,7 +3834,7 @@ let
     meta = {
       homepage = https://github.com/matlink/gplaycli;
       description = "Google Play Downloader via Command line";
-      license = licenses.agl3Plus;
+      license = licenses.agpl3Plus;
       maintainers = with maintainers; [ DamienCassou ];
     };
   };
