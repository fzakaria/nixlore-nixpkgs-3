From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dav1d: 1.5.3 -> 1.5.5
Date: Wed, 16 Dec 2026 19:03:09 +0000
Message-ID: <603347.patch.3149ca0efad1@nixpkgs.nixlore.dev>
In-Reply-To: <603347@nixpkgs.nixlore.dev>
References: <603347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603347/commits/3149ca0efad1db1c902c95e6502e67df3c0236c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dav1d/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dav1d/package.nix b/pkgs/by-name/da/dav1d/package.nix
index c0feda75a56f..c1336b388e59 100644
--- a/pkgs/by-name/da/dav1d/package.nix
+++ b/pkgs/by-name/da/dav1d/package.nix
@@ -27,13 +27,13 @@ assert useVulkan -> withExamples;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dav1d";
-  version = "1.5.3";
+  version = "1.5.5";
 
   src = fetchFromGitHub {
     owner = "videolan";
     repo = "dav1d";
     rev = finalAttrs.version;
-    hash = "sha256-E3da/LJ8HNy1osExmupovqnL8JHgVNzPUCG5F8TJKXQ=";
+    hash = "sha256-wdqkUWbheDvL815VvZXM+V2MopU4gctLB72vRr8zvNs=";
   };
 
   outputs = [
