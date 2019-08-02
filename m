From: "angristan" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vagrant: add angristan as maintainer
Date: Fri, 02 Aug 2019 15:44:26 +0000
Message-ID: <65800.patch.3d3e28bae5a0@nixpkgs.nixlore.dev>
In-Reply-To: <65800@nixpkgs.nixlore.dev>
References: <65800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65800/commits/3d3e28bae5a03ff00c49acdf6809a471ce0bb787
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vagrant/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index e06d9836c21a..4ae020a1442b 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -103,7 +103,7 @@ in buildRubyGem rec {
     description = "A tool for building complete development environments";
     homepage = https://www.vagrantup.com/;
     license = licenses.mit;
-    maintainers = with maintainers; [ aneeshusa ];
+    maintainers = with maintainers; [ aneeshusa angristan ];
     platforms = with platforms; linux ++ darwin;
   };
 }
