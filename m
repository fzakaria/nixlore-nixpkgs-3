From: =?utf-8?q?Val=C3=A9rian_Galliat?= <val@codejam.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libuv: version 1.4.0
Date: Sun, 22 Feb 2015 12:33:32 +0000
Message-ID: <6513.patch.ef86e3c1b512@nixpkgs.nixlore.dev>
In-Reply-To: <6513@nixpkgs.nixlore.dev>
References: <6513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6513/commits/ef86e3c1b512fd1cb67643cb279dc25a4999e64f
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libuv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index 5f7eb7dad3bb..3ce377dfb08a 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -105,4 +105,5 @@ in
   //
   mapAttrs (v: h: mkWithAutotools stable (toVersion v) h) {
     v1_2_0 = "1nbp8qpgw64gl9nrjzxw0ndv1m64cfms0cy5a2883vw6877kizmx";
+    v1_4_0 = "17k028gn07vb9in440wbf0ar0rdl8bi5v4shm8nhj22vfb18dhl5";
   }
