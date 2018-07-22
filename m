From: "Vladyslav Mykhailichenko" <dywedir@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yakuake: fix meta
Date: Sun, 22 Jul 2018 19:48:00 +0000
Message-ID: <43979.patch.386214a32a21@nixpkgs.nixlore.dev>
In-Reply-To: <43979@nixpkgs.nixlore.dev>
References: <43979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43979/commits/386214a32a21e837068f3cda0925c7fc20a8718b
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yakuake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/yakuake/default.nix b/pkgs/applications/misc/yakuake/default.nix
index b53a79cca24b..8f8494ac45b5 100644
--- a/pkgs/applications/misc/yakuake/default.nix
+++ b/pkgs/applications/misc/yakuake/default.nix
@@ -65,6 +65,6 @@ mkDerivation rec {
     homepage = https://yakuake.kde.org;
     description = "Quad-style terminal emulator for KDE";
     maintainers = with lib.maintainers; [ fridh ];
-    licenses = lib.licenses.gpl2;
+    license = lib.licenses.gpl2;
   };
 }
