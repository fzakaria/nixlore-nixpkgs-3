From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mates: fix hash
Date: Thu, 24 Dec 2015 11:17:09 +0000
Message-ID: <11926.patch.c5cdcf89597c@nixpkgs.nixlore.dev>
In-Reply-To: <11926@nixpkgs.nixlore.dev>
References: <11926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11926/commits/c5cdcf89597c428967e7e6fc052f9b07fd7b9b2c
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mates/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/mates/default.nix b/pkgs/tools/misc/mates/default.nix
index 952bd1a2b7d9..236f8865b198 100644
--- a/pkgs/tools/misc/mates/default.nix
+++ b/pkgs/tools/misc/mates/default.nix
@@ -6,7 +6,7 @@ buildRustPackage rec {
   name = "mates-${version}";
   version = "0.1.0";
 
-  depsSha256 = "03mqw9zs3hbsgz8m3qbrbbcg2q47nldfx280dyv0ivfksnlc7lyc";
+  depsSha256 = "0h8i4y7fr57k31s0m4c5dyzwim6y9f01rljvh2kjpnff97fc25xx";
 
   src = fetchFromGitHub {
     owner = "untitaker";
