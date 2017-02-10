From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice-fresh: build on hydra
Date: Fri, 10 Feb 2017 11:12:27 +0000
Message-ID: <22619.patch.606a4791ca79@nixpkgs.nixlore.dev>
In-Reply-To: <22619@nixpkgs.nixlore.dev>
References: <22619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22619/commits/606a4791ca790d13a8cecd9f7b52786143e1626b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index b74483b82747..989cf17e2761 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -266,6 +266,5 @@ in stdenv.mkDerivation rec {
     license = licenses.lgpl3;
     maintainers = with maintainers; [ viric raskin ];
     platforms = platforms.linux;
-    hydraPlatforms = [];
   };
 }
