From: "Ivar" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] adress review comment
Date: Sun, 22 Dec 2019 17:04:43 +0000
Message-ID: <76180.patch.296ae3300dc6@nixpkgs.nixlore.dev>
In-Reply-To: <76180@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180/commits/296ae3300dc6817217ee71b6a90e005b5265b041
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28dea5bf03cf..ff9e7792fc46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25798,7 +25798,7 @@ in
 
   sentencepiece = callPackage ../development/libraries/sentencepiece {};
 
-  xp-pen-g430 = callPackage ../misc/drivers/xp-pen-g430 {};
+  xp-pen-g430 = libsForQt5.callPackage ../misc/drivers/xp-pen-g430 {};
 
   kcli = callPackage ../development/tools/kcli {};
 
