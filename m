From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boost: Make 1.57 the default
Date: Sun, 23 Nov 2014 10:34:57 +0000
Message-ID: <5091.patch.dc16b7cbb66e@nixpkgs.nixlore.dev>
In-Reply-To: <5091@nixpkgs.nixlore.dev>
References: <5091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5091/commits/dc16b7cbb66e5962d422585a6d5c6d920e8032ab
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa7590629106..979fbd866e3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4879,7 +4879,7 @@ let
   boost155 = callPackage ../development/libraries/boost/1.55.nix { };
   boost156 = callPackage ../development/libraries/boost/1.56.nix { };
   boost157 = callPackage ../development/libraries/boost/1.57.nix { };
-  boost = boost156;
+  boost = boost157;
 
   boost_process = callPackage ../development/libraries/boost-process { };
 
