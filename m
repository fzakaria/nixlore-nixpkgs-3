From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] kf5_latest: kf512 -> kf514
Date: Fri, 30 Oct 2015 21:46:26 +0000
Message-ID: <10731.patch.d35baf0fd26d@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/d35baf0fd26d90a754fad7eaaf0bdede62ccf4ca
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c4ae620eca9..c0309c03750e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6753,8 +6753,8 @@ let
   kf510 = recurseIntoAttrs (callPackage ../development/libraries/kde-frameworks-5.10 { });
   kf512 = recurseIntoAttrs (callPackage ../development/libraries/kde-frameworks-5.12 { });
   kf514 = recurseIntoAttrs (import ../development/libraries/kde-frameworks-5.14 { inherit pkgs; });
-  kf5_latest = kf512;
   kf5_stable = kf510;
+  kf5_latest = kf514;
 
   kf5PackagesFun = self: with self; {
 
