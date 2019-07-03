From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kops_1_12: 1.12.2 -> 1.12.3
Date: Wed, 03 Jul 2019 11:27:31 +0000
Message-ID: <64242.patch.2f99b0d6053a@nixpkgs.nixlore.dev>
In-Reply-To: <64242@nixpkgs.nixlore.dev>
References: <64242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64242/commits/2f99b0d6053a42a54b38a6cbc19d9010a26acb7e
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kops/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index cd6cd9ee22b2..d06ce7b2cdb3 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -51,7 +51,7 @@ in rec {
   mkKops = generic;
 
   kops_1_12 = mkKops {
-    version = "1.12.2";
-    sha256 = "0937crwifnld7r5pf5gvab9ibmf8k44dafr9y3hld2p01ijrari1";
+    version = "1.12.3";
+    sha256 = "0rpbaz54l5v1z7ab5kpxcb4jyakkl5ysgz1sxajqmw2d6dvf7xly";
   };
 }
