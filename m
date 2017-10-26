From: "troilus" <chinacaoqiu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudnn: cudnn_cudatoolkit9 update sha256
Date: Thu, 26 Oct 2017 10:04:46 +0000
Message-ID: <30819.patch.eed9e303afc8@nixpkgs.nixlore.dev>
In-Reply-To: <30819@nixpkgs.nixlore.dev>
References: <30819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30819/commits/eed9e303afc825c213dfced124a0e77e786f04a0
X-GitHub-Login: troilusc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/cudnn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/default.nix b/pkgs/development/libraries/science/math/cudnn/default.nix
index db66d8545883..8744a2a955b0 100644
--- a/pkgs/development/libraries/science/math/cudnn/default.nix
+++ b/pkgs/development/libraries/science/math/cudnn/default.nix
@@ -40,6 +40,6 @@ in
     version = "7.0";
     cudatoolkit = cudatoolkit9;
     srcName = "cudnn-${cudatoolkit.majorVersion}-linux-x64-v7.tgz";
-    sha256 = "1ld5x819vya6p2ppmr7i3lz9ac2y81kssgbzgd0lsign7r2qjapc";
+    sha256 = "1ycy413cq9y9yxj20djqv05aarn3qzcy2md3dvvjpvhc269kwn09";
   };
 }
