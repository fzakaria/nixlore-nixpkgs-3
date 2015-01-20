From: "berdario" <berdario@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Forgot to update the all-packages.nix
Date: Tue, 20 Jan 2015 13:44:38 +0000
Message-ID: <5867.patch.81d1422d0d13@nixpkgs.nixlore.dev>
In-Reply-To: <5867@nixpkgs.nixlore.dev>
References: <5867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5867/commits/81d1422d0d13210ee7bf7c3e1ab6eb705ff8120a
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0c792ddbe7e..92a1f9172cc2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7984,7 +7984,7 @@ let
   radius = callPackage ../servers/radius { };
 
   redis = callPackage ../servers/nosql/redis { };
-  redis3 = callPackage ../servers/nosql/redis/3.nix { };
+  redis3 = callPackage ../servers/nosql/redis/3.0.nix { };
 
   redstore = callPackage ../servers/http/redstore { };
 
