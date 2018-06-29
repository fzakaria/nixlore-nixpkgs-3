From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Switch back to default Qt version
Date: Fri, 29 Jun 2018 20:15:44 +0000
Message-ID: <42786.patch.7aa94c92f67c@nixpkgs.nixlore.dev>
In-Reply-To: <42786@nixpkgs.nixlore.dev>
References: <42786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42786/commits/7aa94c92f67cc4073509ade605bbff2e971573aa
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90212ded9d5f..5dd69afc5236 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20569,7 +20569,7 @@ with pkgs;
     boost = boost160;
   };
 
-  librepcb = libsForQt59.callPackage ../applications/science/electronics/librepcb { };
+  librepcb = libsForQt5.callPackage ../applications/science/electronics/librepcb { };
 
   ngspice = callPackage ../applications/science/electronics/ngspice { };
 
