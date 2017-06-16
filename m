From: "remche" <remche@remche.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Yade: init at 2017.01a
Date: Fri, 16 Jun 2017 13:57:06 +0000
Message-ID: <26651.patch.c88769dcd64a@nixpkgs.nixlore.dev>
In-Reply-To: <26651@nixpkgs.nixlore.dev>
References: <26651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26651/commits/c88769dcd64a0e3a50af98645444a82fbf0fc180
X-GitHub-Login: remche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/physics/yade/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
index f2fdec00c610..5af04582ae33 100644
--- a/pkgs/applications/science/physics/yade/default.nix
+++ b/pkgs/applications/science/physics/yade/default.nix
@@ -118,7 +118,7 @@ in
       cmakeFlags="-DCMAKE_INSTALL_PREFIX=$out -DENABLE_GUI=OFF -DSUFFIX=-${version}"
     '';
 
-  };
+  }
 
 
 
