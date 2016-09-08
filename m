From: "DerTim1" <tim.digel@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update all-packages.nix
Date: Thu, 08 Sep 2016 07:59:53 +0000
Message-ID: <18418.patch.0c5911c0af7d@nixpkgs.nixlore.dev>
In-Reply-To: <18418@nixpkgs.nixlore.dev>
References: <18418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18418/commits/0c5911c0af7d1a539e39cadcc75cb57ab23d9e80
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bde668f4686a..5de657b2eb2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4444,7 +4444,7 @@ in
   devpi-client = callPackage ../development/tools/devpi-client {};
 
   drumstick = callPackage ../development/libraries/drumstick { };
-  
+
   ecl = callPackage ../development/compilers/ecl { };
 
   eql = callPackage ../development/compilers/eql {};
