From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] lixPackageSets.latest: 2.95 -> 2.96
Date: Tue, 15 Dec 2026 22:23:43 +0000
Message-ID: <602979.patch.2119b01c7e9d@nixpkgs.nixlore.dev>
In-Reply-To: <602979@nixpkgs.nixlore.dev>
References: <602979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602979/commits/2119b01c7e9d60feb5e7e1a0629cddbd89986001
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222343.w77vcRIdVV5khLpfYEU9iY8TnPwEJ7TJGna0ZJF1h6o@z>

---
 pkgs/tools/package-management/lix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index f6138a5c8053..c7ca1d17da77 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -209,7 +209,7 @@ lib.makeExtensible (
       };
     };
 
-    latest = self.lix_2_95;
+    latest = self.lix_2_96;
 
     stable = self.lix_2_95;
 
