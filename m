From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unfiStable: 5.10.19 -> 5.10.20
Date: Wed, 20 Mar 2019 21:11:33 +0000
Message-ID: <57989.patch.26c76d58c3a6@nixpkgs.nixlore.dev>
In-Reply-To: <57989@nixpkgs.nixlore.dev>
References: <57989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57989/commits/26c76d58c3a67f96152c67b33ab32a368a5c23d5
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index 1e9ce4a232b0..e050c4c9fb9d 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -49,8 +49,8 @@ in rec {
   };
 
   unifiStable = generic {
-    version = "5.10.19";
-    sha256  = "01ylf11z4f86qrw9x0fn1mnxkb8iw0p2kslp7vgxgjp0i3mg3f2q";
+    version = "5.10.20";
+    sha256  = "1zfgwvw7biy8ynrd00invkfv7g2szb482h16aag4ws92x0r376v6";
   };
 
   unifiTesting = unifiStable;
