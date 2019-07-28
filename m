From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Add myself as maintainer
Date: Sun, 28 Jul 2019 06:18:03 +0000
Message-ID: <65492.patch.5dbcaf0d8d8c@nixpkgs.nixlore.dev>
In-Reply-To: <65492@nixpkgs.nixlore.dev>
References: <65492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65492/commits/5dbcaf0d8d8c282bd02d8212309bb887c37b7cd0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/feedreaders/castget/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/feedreaders/castget/default.nix b/pkgs/applications/networking/feedreaders/castget/default.nix
index 71e69edfdb4b..6d26af72ca64 100644
--- a/pkgs/applications/networking/feedreaders/castget/default.nix
+++ b/pkgs/applications/networking/feedreaders/castget/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
       primarily intended for automatic, unattended downloading of podcasts.
     '';
     homepage = "http://castget.johndal.com/";
+    maintainers = with maintainers; [ doronbehar ];
     license = licenses.gpl2;
     platforms = platforms.linux;
   };
