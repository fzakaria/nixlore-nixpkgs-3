From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convertwithmoss: 21.0.0 -> 22.1.0
Date: Tue, 22 Dec 2026 04:40:41 +0000
Message-ID: <605852.patch.b12387b327bf@nixpkgs.nixlore.dev>
In-Reply-To: <605852@nixpkgs.nixlore.dev>
References: <605852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605852/commits/b12387b327bfc0a70d443dcdf86def2f98486ba3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convertwithmoss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/convertwithmoss/package.nix b/pkgs/by-name/co/convertwithmoss/package.nix
index 412441849fc3..77112f19888a 100644
--- a/pkgs/by-name/co/convertwithmoss/package.nix
+++ b/pkgs/by-name/co/convertwithmoss/package.nix
@@ -14,13 +14,13 @@
 }:
 maven.buildMavenPackage rec {
   pname = "convertwithmoss";
-  version = "21.0.0";
+  version = "22.1.0";
 
   src = fetchFromGitHub {
     owner = "git-moss";
     repo = "ConvertWithMoss";
     tag = version;
-    hash = "sha256-HfZSE5scIdzF0rIUaNpo+o2zTQCgEHisLv95pz/kLsU=";
+    hash = "sha256-wVULOgVHXR3X/rLbqvC09ONsOM/+mgrnwqGRKK0HL4A=";
   };
 
   mvnHash = "sha256-Qo6bww4ZzqmntMQDo2jJGnGZ9pfvjq48Yv7phi3TCCs=";
