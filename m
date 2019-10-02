From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kdelibs: gnidorah is maintainer
Date: Wed, 02 Oct 2019 18:39:13 +0000
Message-ID: <70264.patch.ee36267193f5@nixpkgs.nixlore.dev>
In-Reply-To: <70264@nixpkgs.nixlore.dev>
References: <70264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70264/commits/ee36267193f5e924579034b362a10da2fccee047
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykde4/kdelibs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pykde4/kdelibs.nix b/pkgs/development/python-modules/pykde4/kdelibs.nix
index 9803e7800c37..d13898ca6dcd 100644
--- a/pkgs/development/python-modules/pykde4/kdelibs.nix
+++ b/pkgs/development/python-modules/pykde4/kdelibs.nix
@@ -34,5 +34,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     homepage = http://www.kde.org;
     license = with licenses; [ gpl2 fdl12 lgpl21 ];
+    maintainers = with maintainers; [ gnidorah ];
   };
 }
