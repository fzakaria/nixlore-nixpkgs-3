From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] limesuite: fix license
Date: Wed, 25 Apr 2018 19:42:12 +0000
Message-ID: <39504.patch.683b91ea1083@nixpkgs.nixlore.dev>
In-Reply-To: <39504@nixpkgs.nixlore.dev>
References: <39504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39504/commits/683b91ea1083b39958939f487f31e4aaabfa4996
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/limesuite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/limesuite/default.nix b/pkgs/applications/misc/limesuite/default.nix
index e166c7a6b516..fb1ef8fb6696 100644
--- a/pkgs/applications/misc/limesuite/default.nix
+++ b/pkgs/applications/misc/limesuite/default.nix
@@ -47,7 +47,7 @@ in stdenv.mkDerivation {
   meta = with stdenv.lib; {
     description = "Driver and GUI for LMS7002M-based SDR platforms";
     homepage = https://github.com/myriadrf/LimeSuite;
-    license = licenses.apache2;
+    license = licenses.asl20;
     maintainers = with maintainers; [ markuskowa ];
     platforms = platforms.linux;
   };
