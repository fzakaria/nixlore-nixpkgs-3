From: "Yannik Sander" <me@ysndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] also include name change in all-packages
Date: Mon, 23 Jul 2018 00:37:00 +0000
Message-ID: <43991.patch.b74a3d7e598e@nixpkgs.nixlore.dev>
In-Reply-To: <43991@nixpkgs.nixlore.dev>
References: <43991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43991/commits/b74a3d7e598efa723e19b5bbb22042ebbc486719
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1374ae69b613..5089ab89c525 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5252,7 +5252,7 @@ with pkgs;
 
   solaar = callPackage ../applications/misc/solaar {};
 
-  solaar-master = callPackage ../applications/misc/solaar-master {};
+  solaar-unstable = callPackage ../applications/misc/solaar-unstable {};
 
   sourceHighlight = callPackage ../tools/text/source-highlight { };
 
