From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minio: 2019-12-17 -> 2019-12-19
Date: Wed, 18 Dec 2019 16:09:43 +0000
Message-ID: <75879.patch.765cac3b4104@nixpkgs.nixlore.dev>
In-Reply-To: <75879@nixpkgs.nixlore.dev>
References: <75879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75879/commits/765cac3b410415d9868e2be32265cb25df3a2182
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/minio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
index 34e9b7a5fd38..561cbccee66d 100644
--- a/pkgs/servers/minio/default.nix
+++ b/pkgs/servers/minio/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "minio";
-  version = "2019-12-17T23-16-33Z";
+  version = "2019-12-19T22-52-26Z";
 
   src = fetchFromGitHub {
     owner = "minio";
     repo = "minio";
     rev = "RELEASE.${version}";
-    sha256 = "1mjlqmgxmlld09sq5j41rj479j5465xjzmx1pqw47lxanrzzb0lq";
+    sha256 = "1yibbaam0shamqrlbhfx9q7949iby31cji6zpacsw3wacg3skn0p";
   };
 
-  modSha256 = "03icv54xr67c333xwky9g0wpq41pwbjzz6lyn0w2qaipi6xzm1pq";
+  modSha256 = "1a8lhhx82fik4pgr6xr4n8fwx3zhahj9ily3kd4bprb67myr4fm2";
 
   subPackages = [ "." ];
 
