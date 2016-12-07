From: "demoslam" <mao.stingrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silver-searcher: 0.33.0 -> 1.0.2
Date: Wed, 07 Dec 2016 06:37:52 +0000
Message-ID: <20966.patch.d76c48796e0b@nixpkgs.nixlore.dev>
In-Reply-To: <20966@nixpkgs.nixlore.dev>
References: <20966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20966/commits/d76c48796e0b89fc2ea3082e2dafc5afe6cbbed0
X-GitHub-Login: yibum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/silver-searcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/silver-searcher/default.nix b/pkgs/tools/text/silver-searcher/default.nix
index 2f12020afc39..26e1f9ef2759 100644
--- a/pkgs/tools/text/silver-searcher/default.nix
+++ b/pkgs/tools/text/silver-searcher/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "silver-searcher-${version}";
-  version = "0.33.0";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "ggreer";
     repo = "the_silver_searcher";
     rev = "${version}";
-    sha256 = "19705cgn8h476hkfyal3s5kx9mnz64hiz6dihnrx22fa3xvjfzlg";
+    sha256 = "1c504x62yxf4b5k8ixvr97g97nd4kff32flxdjnvxvcrrnany8zx";
   };
 
   NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isLinux "-lgcc_s";
