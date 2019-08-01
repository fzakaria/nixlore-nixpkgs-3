From: "angristan" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] solargraph: add angristan as maintainer
Date: Thu, 01 Aug 2019 11:42:29 +0000
Message-ID: <65719.patch.27e393209784@nixpkgs.nixlore.dev>
In-Reply-To: <65719@nixpkgs.nixlore.dev>
References: <65719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65719/commits/27e3932097841b9e84d1dac5dc4feed98b0cdd57
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/solargraph/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/solargraph/default.nix b/pkgs/development/ruby-modules/solargraph/default.nix
index 0cfd8c5d66b0..f5854a6533d1 100644
--- a/pkgs/development/ruby-modules/solargraph/default.nix
+++ b/pkgs/development/ruby-modules/solargraph/default.nix
@@ -11,7 +11,7 @@ bundlerApp rec {
     description = "IDE tools for the Ruby language";
     homepage = http://www.github.com/castwide/solargraph;
     license = licenses.mit;
-    maintainers = with maintainers; [ worldofpeace nicknovitski ];
+    maintainers = with maintainers; [ worldofpeace nicknovitski angristan ];
     platforms = platforms.unix;
   };
 }
