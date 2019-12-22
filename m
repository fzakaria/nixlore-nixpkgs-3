From: "Ivar" <41924494+IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] im stupid
Date: Sun, 22 Dec 2019 17:04:48 +0000
Message-ID: <76180.patch.d54ac8e40da2@nixpkgs.nixlore.dev>
In-Reply-To: <76180@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180/commits/d54ac8e40da2acce22f843142e66cafa15544e8d
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/xp-pen-g430/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
index a2ab8f06290f..1375266e406d 100644
--- a/pkgs/misc/drivers/xp-pen-g430/default.nix
+++ b/pkgs/misc/drivers/xp-pen-g430/default.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
     description = "Driver for the XP-PEN G430 drawing tablet";
     license = licenses.unfree;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ IvarWithoutBones ];
+    maintainers = with maintainers; [ ivar ];
   };
 }
