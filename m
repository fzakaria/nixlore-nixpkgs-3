From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/72] rPackages.BamScale: fix build
Date: Sat, 05 Dec 2026 20:29:09 +0000
Message-ID: <598093.patch.1a42b2035fee@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/1a42b2035fee8ee69c1614adb7b9b3c8812fb6c6
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202909.BelobpBEICb4bJOc2Nj6Nzxlfp-W0Vn79QmP9_TbvCg@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 77a0af0eb2ed..5f47ea1adec0 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1232,6 +1232,7 @@ let
       which
     ];
     BNSP = [ pkgs.gsl ];
+    BamScale = [ pkgs.zlib ];
     BayesChange = [ pkgs.gsl ];
     BayesSAE = [ pkgs.gsl ];
     BayesVarSel = [ pkgs.gsl ];
