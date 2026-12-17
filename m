From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chsrc: 0.2.7 -> 0.2.8
Date: Thu, 17 Dec 2026 13:03:41 +0000
Message-ID: <603764.patch.ee5baf926182@nixpkgs.nixlore.dev>
In-Reply-To: <603764@nixpkgs.nixlore.dev>
References: <603764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603764/commits/ee5baf926182fe5bc8fa3a05149ccfbffdd9192c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chsrc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chsrc/package.nix b/pkgs/by-name/ch/chsrc/package.nix
index b205e0e2875c..6991f20bb56a 100644
--- a/pkgs/by-name/ch/chsrc/package.nix
+++ b/pkgs/by-name/ch/chsrc/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chsrc";
-  version = "0.2.7";
+  version = "0.2.8";
 
   src = fetchFromGitHub {
     owner = "RubyMetric";
     repo = "chsrc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8GSsxFrZSQkJvJVsBTlCQFY5a2tG92CZVCWameRBEVY=";
+    hash = "sha256-GrqO2RQT93Gf8B2zYX4fU6WQ+i9gV+QaQg10NrMVXDo=";
   };
 
   nativeBuildInputs = [ texinfo ];
